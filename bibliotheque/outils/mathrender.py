#!/usr/bin/env python3
"""mathrender.py — formules LaTeX -> images PNG pour le PDF (MathJax en priorité, mathtext STIX en secours).

Usage depuis mise_en_page.py :
    protect(text)            -> (texte avec jetons, liste des formules)   [avant toute mise en forme]
    restore(text, maths, fs) -> texte avec balises <img/> reportlab
    display_rows(tex, fs)    -> liste de dicts {path, w, h, d} pour une formule hors texte
"""
import hashlib
import json
import re
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.image as mimage
import numpy as np
from matplotlib import mathtext, rcParams
from matplotlib.font_manager import FontProperties

rcParams["mathtext.fontset"] = "stix"
rcParams["font.family"] = "STIXGeneral"

DPI = 300
_PARSER = mathtext.MathTextParser("agg")
CACHE = Path("math_cache")
TOKEN = "\u00a7"  # § : reste intact dans sanitize_winansi / escape_xml / inline_markup


def set_cache(directory):
    global CACHE
    CACHE = Path(directory)
    CACHE.mkdir(parents=True, exist_ok=True)


# ─── Adaptation LaTeX -> sous-ensemble compris par mathtext ──────────────────

_SIMPLE = [
    (r"\\operatorname\*?\{([^{}]*)\}", r"\\mathrm{\1}"),
    (r"\\tag\*?\{[^{}]*\}", ""),
    (r"\\(?:big|Big|bigg|Bigg)[lrm]?(?![a-zA-Z])", ""),
    (r"\\[td]frac", r"\\frac"),
    (r"\\xrightarrow\{((?:[^{}]|\{[^{}]*\})*)\}", r"\\rightarrow^{\1}"),
    (r"\\xleftarrow\{((?:[^{}]|\{[^{}]*\})*)\}", r"\\leftarrow^{\1}"),
    (r"\\bmod(?![a-zA-Z])", r"\\ \\mathrm{mod}\\ "),
    (r"\\pmod\{([^{}]*)\}", r"\\ (\\mathrm{mod}\\ \1)"),
    (r"\\underbrace\{((?:[^{}]|\{[^{}]*\})*)\}_\{((?:[^{}]|\{[^{}]*\})*)\}", r"{\1}_{\2}"),
    (r"\\underbrace\{((?:[^{}]|\{[^{}]*\})*)\}", r"{\1}"),
    (r"\\overbrace\{((?:[^{}]|\{[^{}]*\})*)\}\^\{([^{}]*)\}", r"{\1}^{\2}"),
    (r"\\overbrace\{((?:[^{}]|\{[^{}]*\})*)\}", r"{\1}"),
    (r"\\!", ""),
    (r"\\displaystyle|\\textstyle|\\scriptstyle|\\limits|\\nolimits", ""),
    (r"\\mathbbm\{", r"\\mathbb{"),
    (r"\\(?:bm|boldsymbol)\{", r"\\mathbf{"),
    (r"\\argmax", r"\\mathrm{arg\\,max}"),
    (r"\\argmin", r"\\mathrm{arg\\,min}"),
    (r"\\(?:textbf|mathit)\{", r"\\mathbf{"),
    (r"\\mathrm\{\s*\}", ""),
]

_ENV = re.compile(
    r"\\begin\{(cases|pmatrix|bmatrix|vmatrix|matrix|aligned|align\*?|array|split|gathered)\}"
    r"(?:\{[^}]*\})?(.*?)\\end\{\1\}",
    re.S,
)


def _group(s, i):
    """Contenu du groupe {...} qui commence en s[i] (accolades équilibrées) et indice de fin."""
    depth = 0
    for j in range(i, len(s)):
        if s[j] == "{":
            depth += 1
        elif s[j] == "}":
            depth -= 1
            if depth == 0:
                return s[i + 1:j], j + 1
    return s[i + 1:], len(s)


def _braced_commands(tex):
    r"""\underbrace{X}_{L} -> {X}_{L} ; \overbrace{X}^{L} -> {X}^{L} (mathtext ne les connaît pas)."""
    for cmd, link in ((r"\underbrace", "_"), (r"\overbrace", "^")):
        while True:
            k = tex.find(cmd + "{")
            if k < 0:
                break
            body, end = _group(tex, k + len(cmd))
            label = ""
            if tex[end:end + 2] == link + "{":
                label, end2 = _group(tex, end + 1)
                end = end2
                tex = tex[:k] + "{" + body + "}" + link + "{" + label + "}" + tex[end:]
            else:
                tex = tex[:k] + "{" + body + "}" + tex[end:]
    return tex


def adapt(tex):
    tex = re.sub(r"\\sqrt\s*(\d+|[A-Za-z])", r"\\sqrt{\1}", tex.strip())   # \sqrt2 -> \sqrt{2}
    tex = re.sub(r"\\boxed\{", "{", tex)                                    # \boxed non pris en charge
    tex = re.sub(r"\\implies", r"\\Rightarrow", tex)
    tex = re.sub(r"\\iff", r"\\Leftrightarrow", tex)
    tex = re.sub(r"\\[td]frac", r"\\frac", tex)
    tex = re.sub(r"\\frac\s*(\d)\s*(\d)", r"\\frac{\1}{\2}", tex)            # \frac12 -> \frac{1}{2}
    tex = re.sub(r"\\[;:,!]|\\quad|\\qquad", " ", tex)                     # espacements fins
    tex = _braced_commands(tex)
    for pattern, repl in _SIMPLE:
        tex = re.sub(pattern, repl, tex)
    return re.sub(r"\s+", " ", tex).strip()


def split_rows(tex):
    """Les environnements multi-lignes (cases, matrices, aligned) sont rendus ligne par ligne."""
    m = _ENV.search(tex)
    if not m:
        return [tex]
    pre, post = tex[: m.start()].strip(), tex[m.end():].strip()
    rows = [r.strip() for r in re.split(r"\\\\", m.group(2)) if r.strip()]
    rows = [re.sub(r"\s*&\s*", r"\\quad ", r) for r in rows]
    if m.group(1) == "cases":
        rows = [r"\{\; " + r for r in rows]
    if rows:
        if pre:
            rows[0] = pre + " " + rows[0]
        if post:
            rows[-1] = rows[-1] + " " + post
    return rows or [tex]


def _attempts(tex):
    yield tex
    t2 = re.sub(r"\\text\{", r"\\mathrm{", tex)
    yield t2
    yield re.sub(r"\\(?:left|right)(?![a-zA-Z])", "", t2)


def _render_one(tex, fontsize):
    key = hashlib.sha1(f"{fontsize:.2f}|{tex}".encode("utf-8")).hexdigest()[:20]
    png, meta = CACHE / f"{key}.png", CACHE / f"{key}.json"
    if png.exists() and meta.exists():
        d = json.loads(meta.read_text())
        return {"path": str(png), **d}
    CACHE.mkdir(parents=True, exist_ok=True)
    for variant in _attempts(tex):
        try:
            rp = _PARSER.parse(f"${variant}$", dpi=DPI, prop=FontProperties(size=fontsize))
            ink = rp.image.astype(float) / 255.0  # masque : 1 = encre
            rgb = np.repeat((1.0 - ink)[..., None], 3, axis=2)  # encre noire sur fond blanc
            mimage.imsave(str(png), rgb.clip(0, 1))
            h_px, w_px = ink.shape
            d = {"w": w_px * 72.0 / DPI, "h": h_px * 72.0 / DPI, "d": float(rp.depth) * 72.0 / DPI}
            meta.write_text(json.dumps(d))
            return {"path": str(png), **d}
        except Exception:  # formule non prise en charge par mathtext
            continue
    return None


def render(tex, fontsize):
    """Rend une formule (une seule ligne) ; None si aucun moteur ne sait l'écrire."""
    return mathjax(tex, fontsize, True) or _render_one(adapt(tex), fontsize)


def display_rows(tex, fontsize):
    img = mathjax(tex, fontsize, True)
    if img is not None:
        return [img]
    rows = []
    for r in split_rows(adapt(tex)):
        img = _render_one(r, fontsize)
        if img is None:
            return None
        rows.append(img)
    return rows


# ─── Extraction / réinjection dans un texte markdown ─────────────────────────

_DOLLAR2 = re.compile(r"(?<![\\$])\$\$(.+?)\$\$", re.S)
_DOLLAR1 = re.compile(r"(?<![\\$])\$(?!\s)([^$\n]+?)(?<![\s\\])\$")


def protect(text):
    """Remplace chaque formule par un jeton §Mn§ avant la mise en forme du texte."""
    maths = []

    def grab(m):
        maths.append(m.group(1))
        return f"{TOKEN}M{len(maths) - 1}{TOKEN}"

    def grab_inline(m):
        # "$5 et $10" (prix) : un $ fermant suivi d'un chiffre n'est une formule que si elle contient du LaTeX
        if m.string[m.end():m.end() + 1].isdigit() and not re.search(r"[\\^_{]", m.group(1)):
            return m.group(0)
        return grab(m)

    text = text.replace("\\$", f"{TOKEN}D{TOKEN}")
    text = _DOLLAR2.sub(grab, text)
    text = _DOLLAR1.sub(grab_inline, text)
    return text, maths


_LIMIT_OPS = re.compile(
    r"\\(sum|prod|coprod|int|oint|bigcup|bigcap|bigoplus|lim|max|min|sup|inf|argmax|argmin)(?![a-zA-Z])(?=\s*[_^])"
)


def inline_style(tex):
    r"""En ligne, les bornes des opérateurs vont à droite (style texte) : {\sum}_{i=1}^{n}."""
    return _LIMIT_OPS.sub(lambda m: "{\\" + m.group(1) + "}", tex)


def restore(text, maths, fontsize, fallback=lambda s: s):
    def sub(m):
        tex = maths[int(m.group(1))]
        img = mathjax(tex, fontsize, False)
        if img is not None:
            return (f'<img src="{img["path"]}" width="{img["w"]:.2f}" height="{img["h"]:.2f}" '
                    f'valign="{-img["d"]:.2f}"/>')
        rows = split_rows(inline_style(adapt(tex)))
        parts = []
        for r in rows:
            img = _render_one(r, fontsize)
            if img is None:
                return "<i>" + fallback(lisible(tex)) + "</i>"
            parts.append(
                f'<img src="{img["path"]}" width="{img["w"]:.2f}" height="{img["h"]:.2f}" '
                f'valign="{-img["d"]:.2f}"/>'
            )
        return " ; ".join(parts)

    text = re.sub(f"{TOKEN}M(\\d+){TOKEN}", sub, text)
    return text.replace(f"{TOKEN}D{TOKEN}", "$")


# ─── Formules écrites en texte brut (blocs de code) -> LaTeX ─────────────────

_GREC = {'α': 'alpha', 'β': 'beta', 'γ': 'gamma', 'δ': 'delta', 'ε': 'varepsilon', 'ζ': 'zeta', 'η': 'eta', 'θ': 'theta', 'κ': 'kappa',
         'λ': 'lambda', 'μ': 'mu', 'ν': 'nu', 'ξ': 'xi', 'π': 'pi', 'ρ': 'rho', 'σ': 'sigma', 'τ': 'tau', 'φ': 'varphi', 'χ': 'chi',
         'ψ': 'psi', 'ω': 'omega', 'Γ': 'Gamma', 'Δ': 'Delta', 'Θ': 'Theta', 'Λ': 'Lambda', 'Π': 'Pi', 'Σ': 'Sigma', 'Φ': 'Phi', 'Ψ': 'Psi', 'Ω': 'Omega'}
_SYMB = {'·': r'\cdot ', '×': r'\times ', '÷': r'\div ', '≈': r'\approx ', '≤': r'\leq ', '≥': r'\geq ', '≠': r'\neq ', '→': r'\rightarrow ',
         '←': r'\leftarrow ', '⇒': r'\Rightarrow ', '±': r'\pm ', '∞': r'\infty ', '∑': r'\sum ', '∫': r'\int ', '∂': r'\partial ', '°': r'^{\circ}',
         '−': '-', '–': '-', '√': r'\sqrt ', '…': r'\ldots ', '%': r'\%', '∈': r'\in ', '∝': r'\propto ', '⁻¹': '^{-1}'}
_EXP = {'²': '2', '³': '3', '¹': '1', '⁰': '0', '⁴': '4', '⁵': '5', '⁶': '6', '⁷': '7', '⁸': '8', '⁹': '9', 'ⁿ': 'n'}
_IND = {'₀': '0', '₁': '1', '₂': '2', '₃': '3', '₄': '4', '₅': '5', '₆': '6', '₇': '7', '₈': '8', '₉': '9', 'ᵢ': 'i', 'ⱼ': 'j', 'ₙ': 'n', 'ₘ': 'm', 'ₖ': 'k'}
_FONCS = {'sin', 'cos', 'tan', 'ln', 'log', 'exp', 'max', 'min', 'arctan', 'arccos', 'arcsin', 'sqrt'}
_REL = re.compile(r'[=≈≤≥≠→⇒∝]')
_UNITES = r'(mm|cm|km|kg|mg|ms|min|Hz|kHz|kW|MW|kWh|Wh|rad|bpm|BPM|N|Pa|kPa|MPa|bar|°C|V|W|J|A|s|h|m|g|l|L)'


def ligne_formule(l):
    """Vrai si la ligne ressemble à une formule écrite en texte brut."""
    l = l.strip()
    if not l or len(l) > 90 or not _REL.search(l) or l.startswith(('#', '//', '-', '*', '>', '[', '|')):
        return False
    if re.search(r'[{};"\'!]|==|https?:|:\s*$|\s:\s|\b(def|return|if|for|import|const|let|var|print|IF|SUM|OR|AND)\b', l):
        return False
    if l.startswith('=') or re.search(r'\b[A-Z]{1,2}\d{1,3}\b\s*[=*+/]', l):   # formules de tableur
        return False
    mots = [w for w in re.findall(r'[A-Za-zÀ-ÿ]{4,}', l) if w.lower() not in _FONCS]
    return len(mots) <= 2


def bloc_formules(lignes):
    """Vrai si toutes les lignes non vides d'un bloc de code sont des formules (au plus 10 lignes)."""
    ls = [l for l in lignes if l.strip()]
    return 0 < len(ls) <= 10 and all(ligne_formule(l) for l in ls)


def texte_vers_latex(l):
    """Traduit une formule écrite en texte brut (Unicode) en LaTeX pour mathtext."""
    t = re.sub(r'\s*[✔✓✗✘]+.*$', '', l.strip())
    t = t.replace('->', '→').replace('=>', '⇒')
    t = re.sub('[' + ''.join(_IND) + ']+', lambda m: '_{' + ''.join(_IND[c] for c in m.group(0)) + '}', t)
    t = t.replace('⁻¹', '^{-1}')
    t = re.sub('[' + ''.join(_EXP) + ']+', lambda m: '^{' + ''.join(_EXP[c] for c in m.group(0)) + '}', t)
    # √( … ) et √37 -> \sqrt{…}
    while '√' in t:
        i = t.index('√'); j = i + 1
        while j < len(t) and t[j] == ' ': j += 1
        if j < len(t) and t[j] == '(':
            n, k = 0, j
            for k in range(j, len(t)):
                n += {'(': 1, ')': -1}.get(t[k], 0)
                if n == 0: break
            t = t[:i] + '\\sqrt{' + t[j + 1:k] + '}' + t[k + 1:]
        else:
            m = re.match(r'[A-Za-z0-9,.]+', t[j:])
            t = t[:i] + '\\sqrt{' + (m.group(0) if m else '') + '}' + t[j + (m.end() if m else 0):]
    # indices sur une lettre grecque : ρ_grand -> ρ_{\mathrm{grand}}
    t = re.sub('([' + ''.join(_GREC) + '])_([A-Za-zÀ-ÿ0-9]+)', lambda m: m.group(1) + '_{' + (m.group(2) if len(m.group(2)) == 1 else '\\mathrm{' + m.group(2) + '}') + '}', t)
    t = re.sub(r'(\d),(\d)', r'\1{,}\2', t)                                    # virgule décimale
    t = re.sub(r'(\d)\s?' + _UNITES + r'\b', r'\1\\,\\mathrm{\2}', t)               # unités après un nombre
    def ident(m):
        w = m.group(0)
        if w in _FONCS: return '\\' + w if w != 'sqrt' else r'\sqrt'
        base, _, idx = w.partition('_')
        if idx: return (base if len(base) == 1 else r'\mathrm{' + base + '}') + '_{' + (idx if len(idx) == 1 else r'\mathrm{' + idx + '}') + '}'
        m2 = re.fullmatch(r'([A-Za-z])(\d+)', w)
        if m2: return m2.group(1) + '_{' + m2.group(2) + '}'
        return w if len(w) == 1 else r'\mathrm{' + w + '}'
    t = re.sub(r'(?<![\\{])\b[A-Za-zÀ-ÿ][A-Za-zÀ-ÿ0-9]*(?:_[A-Za-zÀ-ÿ0-9]+)?(?![A-Za-zÀ-ÿ0-9{])', ident, t)
    for a, b in _GREC.items(): t = t.replace(a, '\\' + b + ' ')
    for a, b in _SYMB.items(): t = t.replace(a, b)
    t = re.sub(r'\\mathrm\{([^{}]*[À-ÿ][^{}]*)\}', lambda m: r'\mathrm{' + m.group(1) + '}', t)
    t = re.sub(r'(\\mathrm\{[^{}]*\})\s+(?=[A-Za-z\\])', r'\1\\ ', t)   # garder l'espace après un mot
    return t.replace('  ', ' ')


_API = re.compile(r'[ˈˌːəɛɔʃʒŋɲʁɥɑœøɪʊʌæðθ̃]')


def span_formule(s):
    """Vrai si un passage `entre accents graves` est une petite formule (et non un terme, un code ou de l'API)."""
    s = s.strip()
    if not s or len(s) > 60 or re.search(r'[\[\]|:_"\'#@{};`]|https?', s):
        return False
    if (s.startswith('/') and s.endswith('/')) or re.search(r'[ˈˌːəɛɔʃʒŋɲʁɥɑœøɪʊʌæð]', s):
        return False                                   # transcription phonétique
    if re.search(r'\b[A-Z]{3,}\b', s):
        return False                                   # identifiant en capitales
    if len(s) == 1 and (s.isalpha() or s in _GREC):
        return True                                    # une variable seule : `r`, `θ`
    mots = [w for w in re.findall(r'[A-Za-zÀ-ÿ]{4,}', s) if w.lower() not in _FONCS]
    if len(mots) > 1:
        return False
    grec = any(c in _GREC for c in s)
    oper = re.search(r'−|\s-\s|->|=>|[=≈×·÷±√²³⁻≤≥→∞∝]|\d\s*[-+*/^]\s*\d|[A-Za-z]\s*[+*/^]\s*[A-Za-z0-9]', s)
    return bool(grec or oper)


# ─── Moteur principal : MathJax (LaTeX complet) -> SVG -> PNG ────────────────
import os as _os, subprocess as _sp, atexit as _atexit
_MJ = {"p": None, "off": False}
_MJ_SRV = Path(__file__).with_name("mathjax_srv.js")
_MJ_DIR = _os.environ.get("MATHJAX_DIR") or str(Path(__file__).with_name("node_modules"))


def _mj_call(tex, display):
    if _MJ["off"]:
        return None
    try:
        if _MJ["p"] is None:
            if not Path(_MJ_DIR, "mathjax-full").exists():
                _MJ["off"] = True
                return None
            _MJ["p"] = _sp.Popen(["node", str(_MJ_SRV)], stdin=_sp.PIPE, stdout=_sp.PIPE, text=True, bufsize=1,
                                 env={**_os.environ, "MATHJAX_DIR": _MJ_DIR})
            _atexit.register(_MJ["p"].kill)
        _MJ["p"].stdin.write(json.dumps({"tex": tex, "display": display}) + "\n")
        _MJ["p"].stdin.flush()
        r = json.loads(_MJ["p"].stdout.readline())
        return r["svg"] if r.get("ok") else None
    except Exception:
        _MJ["off"] = True
        return None


def _num(pat, s, default=0.0):
    m = re.search(pat, s)
    return float(m.group(1)) if m else default


def _gris(png):
    """Formule noire sur fond blanc : stockée en niveaux de gris (trois fois plus légère dans le PDF)."""
    from PIL import Image
    im = Image.open(png)
    if im.mode == "L":
        return
    if im.mode in ("RGBA", "LA", "P"):
        im = im.convert("RGBA"); fond = Image.new("RGBA", im.size, "white"); fond.alpha_composite(im); im = fond
    im.convert("L").save(png, optimize=True)


def mathjax(tex, fontsize, display=False):
    """Rend une formule LaTeX complète (cases, matrices, \\mathbb{1}, \\big…) ; None en cas d'échec."""
    key = hashlib.sha1(f"mj|{fontsize:.2f}|{int(display)}|{tex}".encode("utf-8")).hexdigest()[:20]
    png, meta = CACHE / f"{key}.png", CACHE / f"{key}.json"
    if png.exists() and meta.exists():
        return {"path": str(png), **json.loads(meta.read_text())}
    tex = re.sub(r"\\([*])", r"\1", tex)          # échappement markdown dans une formule : u^\* -> u^*
    svg = _mj_call(tex.strip(), display)
    if not svg:
        return None
    try:
        import cairosvg
        vb = [float(x) for x in re.search(r'viewBox="([^"]+)"', svg).group(1).split()]
        h_ex = _num(r'height="([\d.]+)ex"', svg, 1.0)
        va_ex = _num(r'vertical-align:\s*(-?[\d.]+)ex', svg)
        w_pt, h_pt = vb[2] / 1000.0 * fontsize, vb[3] / 1000.0 * fontsize
        d_pt = -va_ex / h_ex * h_pt if h_ex else 0.0
        svg = svg.replace("currentColor", "#000000")
        CACHE.mkdir(parents=True, exist_ok=True)
        cairosvg.svg2png(bytestring=svg.encode("utf-8"), write_to=str(png), background_color="white",
                         output_width=max(1, round(w_pt * DPI / 72)), output_height=max(1, round(h_pt * DPI / 72)))
        _gris(png)
        d = {"w": w_pt, "h": h_pt, "d": d_pt}
        meta.write_text(json.dumps(d))
        return {"path": str(png), **d}
    except Exception:
        return None


def lisible(tex):
    """Dernier recours : la formule en symboles lisibles (jamais le code LaTeX brut)."""
    try:
        from pylatexenc.latex2text import LatexNodes2Text
        t = LatexNodes2Text(math_mode="text").latex_to_text(tex)
        return re.sub(r"\s+", " ", t).strip()
    except Exception:
        return re.sub(r"\\([A-Za-z]+)", r"\1", tex).replace("{", "").replace("}", "")


def texte_sans_dollars(s):
    """Pour les titres, la table des matières et les en-têtes : $…$ devient du texte lisible."""
    s = re.sub(r"(?<![\\$])\$\$(.+?)\$\$", lambda m: lisible(m.group(1)), s, flags=re.S)
    return re.sub(r"(?<![\\$])\$(?!\s)([^$\n]+?)(?<![\s\\])\$",
                  lambda m: lisible(m.group(1)) if re.search(r"[\\^_{]", m.group(1)) else m.group(0), s)
