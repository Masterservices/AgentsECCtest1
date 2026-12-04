// Service de rendu LaTeX -> SVG (MathJax 3, toutes extensions).
// Entrée : une ligne JSON par formule {"tex": "...", "display": true|false}
// Sortie : une ligne JSON {"ok": bool, "svg": "...", "err": "..."}
const path = require('path');
const MJ = process.env.MATHJAX_DIR || path.join(__dirname, 'node_modules');
const { mathjax } = require(path.join(MJ, 'mathjax-full/js/mathjax.js'));
const { TeX } = require(path.join(MJ, 'mathjax-full/js/input/tex.js'));
require(path.join(MJ, 'mathjax-full/js/input/tex/AllPackages.js'));
const { SVG } = require(path.join(MJ, 'mathjax-full/js/output/svg.js'));
const { liteAdaptor } = require(path.join(MJ, 'mathjax-full/js/adaptors/liteAdaptor.js'));
const { RegisterHTMLHandler } = require(path.join(MJ, 'mathjax-full/js/handlers/html.js'));

const adaptor = liteAdaptor();
RegisterHTMLHandler(adaptor);
const tex = new TeX({
  packages: ['base', 'configmacros', 'ams', 'newcommand', 'boldsymbol', 'braket', 'cancel', 'color', 'mathtools', 'textmacros', 'unicode', 'upgreek', 'bbox', 'cases', 'physics', 'mhchem', 'textcomp', 'units'],
  macros: { degres: '^{\\circ}', mathbbm: ['\\mathbb{#1}', 1] },
  formatError: (jax, err) => { throw err; },
});
const svg = new SVG({ fontCache: 'none' });
const doc = mathjax.document('', { InputJax: tex, OutputJax: svg });

const rl = require('readline').createInterface({ input: process.stdin });
rl.on('line', (line) => {
  let out;
  try {
    const q = JSON.parse(line);
    const node = doc.convert(q.tex, { display: !!q.display, em: 16, ex: 8, containerWidth: 80 * 16 });
    const s = adaptor.innerHTML(node);
    out = s.includes('data-mjx-error') || s.includes('merror') ? { ok: false, err: 'merror' } : { ok: true, svg: s };
  } catch (e) {
    out = { ok: false, err: String(e && e.message || e) };
  }
  process.stdout.write(JSON.stringify(out) + '\n');
});
