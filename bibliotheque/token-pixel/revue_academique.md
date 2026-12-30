# Fiche académique — Du Token au Pixel : Transformer un Grand Modèle de Langage en Générateur d'Images

Édition : Bibliothèque historique  
Note académique : **15.04/20** (rang 37 sur 382)  
Niveau : master · Discipline : Intelligence artificielle · Dewey : 006  
Verdicts : 1 citable, 4 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 16 | 14 | 18 | 14 | 15 | 15.4 |
| Sources et références | 14 | 11 | 19 | 10 | 8 | 12.4 |
| Exactitude conceptuelle | 17 | 13 | 19 | 15 | 16 | 16.0 |
| Profondeur | 16 | 15 | 18 | 16 | 14 | 15.8 |
| Honnêteté épistémique | 15 | 14 | 19 | 14 | 13 | 15.0 |
| Usage en enseignement | 17 | 16 | 18 | 16 | 15 | 16.4 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 15.8/20, niveau master)  
Forces : Plan en six parties d'une progression logique claire (fondations → tokenisation → modélisation autoregressive → alignement → évaluation → déploiement), démonstrations techniques exactes (comptage de tokens, complexité quadratique de l'attention, quantification résiduelle RQ-VAE) et un chapitre de limites assumées qui cartographie honnêtement les verrous scientifiques.  
Faiblesses : La bibliographie, majoritairement composée d'ouvrages généralistes, omet plusieurs sources primaires pourtant citées dans le texte (VQ-VAE de van den Oord, MaskGIT, MAR, RQ-VAE), et certaines affirmations quantitatives chiffrées (gains de PSNR de 1,5 à 2,5 dB) sont avancées sans référence vérifiable dans les extraits.

**Bibliothécaire universitaire** (citable avec réserves, 13.55/20, niveau master)  
Forces : Plan progressif et pédagogique, couvrant concrètement tokenisation visuelle, modélisation autorégressive, évaluation et déploiement avec un souci réel des compromis et des limites.  
Faiblesses : Bibliographie trop générale et sans citations ponctuelles, erreurs factuelles sur DALL·E 1 et le RQ-VAE, affirmations quantitatives non sourcées et relecture perfectible.

**Professeur de la discipline** (citable, 18.5/20, niveau master)  
Forces : Synthèse remarquable et à jour sur l'adaptation des architectures de LLM à la génération visuelle, alliant intuitions géométriques et profondeur technique rare.  
Faiblesses : Le style parfois trop conversationnel et l'absence de citations intra-texte précises pour les architectures spécifiques affaiblissent légèrement l'ancrage académique formel.

**Épistémologue** (citable avec réserves, 13.9/20, niveau master)  
Forces : Le livre articule théorie, architectures et protocoles pratiques avec une structure claire et consacre un chapitre entier aux limites techniques, scientifiques et éthiques de l'approche.  
Faiblesses : La bibliographie omet la plupart des articles primaires des techniques traitées (VQGAN, RQ-VAE, MaskGIT, MAR, FID, ViT…) et plusieurs affirmations empiriques chiffrées restent sans source identifiable.

**Pédagogue universitaire** (citable avec réserves, 13.45/20, niveau master)  
Forces : Structure pédagogique claire et exposition progressive couvrant tout le chaîne token-pixel, avec des explications techniques exactes sur les comptages de tokens, les architectures DALL·E et les artefacts de quantification.  
Faiblesses : La bibliographie ignore presque entièrement la littérature primaire centrale du sujet (VQ-VAE, VQGAN, MaskGIT, MAR, Parti, PixelRNN/PixelCNN) et des affirmations quantitatives clés restent sans source.

## Corrections pour une version académique

1. Ajouter les articles fondateurs effectivement mobilisés (VQ-VAE/VAE de van den Oord, MaskGIT, MAR, RQ-VAE, Parti/ImageGen) à la bibliographie, en distinguant clairement sources primaires et ouvrages de synthèse. *(Méthodologiste)*
2. Sourcer ou nuancer les résultats chiffrés empiriques (gains de PSNR, tailles de codebook typiques) par des références expérimentales ou des protocoles de reproduction. *(Méthodologiste)*
3. Préciser le statut épistémique de chaque affirmation : séparer résultats établis, pratiques d'ingénierie courantes et hypothèses de recherche ouverts dans la prose. *(Méthodologiste)*
4. Ajouter des citations inline et les références primaires manquantes (VQ-VAE, VQGAN, ViT, MaskGIT, MAR, RQ-VAE, DALL·E 1/2, Imagen, DiT, FID/IS/LPIPS). *(Bibliothécaire universitaire)*
5. Corriger les erreurs factuelles : DALL·E 1 n'utilise pas de super-résolution par diffusion et génère une grille de 32×32 tokens pour une image 256×256 ; un RQ-VAE à K niveaux produit K codes par patch, donc une séquence K fois plus longue. *(Bibliothécaire universitaire)*
6. Sourcer ou retirer les chiffres précis (gain PSNR de 1,5–2,5 dB), préciser les protocoles expérimentaux et effectuer une relecture technique et linguistique. *(Bibliothécaire universitaire)*
7. Formaliser davantage les équations de perte (LPIPS, MSE) et d'attention dans le corps du texte pour ancrer mathématiquement les intuitions. *(Professeur de la discipline)*
8. Ajouter des références directes intra-texte vers les articles fondateurs (ex: Esser et al. pour VQGAN, Lee et al. pour RQ-VAE) au lieu de renvoyer à la bibliographie globale. *(Professeur de la discipline)*
9. Intégrer des tableaux d'ablation chiffrés et systématiques pour étayer les affirmations sur les gains de PSNR et les coûts computationnels. *(Professeur de la discipline)*
10. Compléter la bibliographie avec les articles fondateurs et les références primaires correspondant à chaque technique et métrique discutée. *(Épistémologue)*
11. Citer ou reformuler explicitement comme hypothèses ou résultats d'auteur les données chiffrées non référencées (ex. gains de PSNR du RQ-VAE). *(Épistémologue)*
12. Distinguer dans le texte ce qui est établi par la littérature, ce qui relève des pratiques d'ingénierie courantes et ce qui constitue une suggestion propre à l'auteur. *(Épistémologue)*
13. Intégrer les articles fondateurs sur la génération autorégressive d'images et la tokenisation visuelle (VQ-VAE, VQGAN, MaskGIT, MAR, PixelCNN) à la bibliographie et les citer dans le texte *(Pédagogue universitaire)*
14. Citer des références précises pour les résultats quantitatifs (gains de PSNR du RQ-VAE, performances typiques) et remplacer les formulations vague comme « il est constaté » *(Pédagogue universitaire)*
15. Renforcer l'appareil critique en ajoutant un tableau comparatif systématique des approches avec leurs références primaires et leurs limites documentées *(Pédagogue universitaire)*
