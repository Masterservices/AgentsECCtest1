# Fiche académique — Forteresse Numérique

Édition : Bibliothèque historique  
Note académique : **14.22/20** (rang 64 sur 382)  
Niveau : vulgarisation · Discipline : Cybersécurité · Dewey : 005  
Verdicts : 1 citable, 4 avec réserves, 0 non académique

## Notes par critère

| Critère | Méthodologiste | Bibliothécaire universitaire | Professeur de la discipline | Épistémologue | Pédagogue universitaire | Moyenne |
|---|---|---|---|---|---|---|
| Rigueur du raisonnement | 13 | 16 | 14 | 13 | 16 | 14.4 |
| Sources et références | 11 | 17 | 11 | 10 | 14 | 12.6 |
| Exactitude conceptuelle | 15 | 18 | 15 | 14 | 18 | 16.0 |
| Profondeur | 11 | 12 | 12 | 12 | 15 | 12.4 |
| Honnêteté épistémique | 14 | 17 | 13 | 12 | 17 | 14.6 |
| Usage en enseignement | 15 | 15 | 16 | 14 | 19 | 15.8 |

## Ce que disent les jurés

**Méthodologiste** (citable avec réserves, 13.0/20, niveau vulgarisation)  
Forces : Les définitions techniques (chiffrement symétrique/asymétrique, hachage, TPM, déniabilité plausible) sont exactes et pédagogiquement bien articulées, avec une honnêteté épistémique explicite sur l'absence de risque zéro.  
Faiblesses : L'appareil critique est quasi absent : aucune citation intra-textuelle, aucune référence aux normes (NIST SP 800-63, RFC), aucune discussion des limites de validité temporelle des recommandations pratiques, et la bibliographie se limite à des ouvrages grand public sans littérature académique ou technique de référence.

**Bibliothécaire universitaire** (citable avec réserves, 16.0/20, niveau vulgarisation)  
Forces : Pédagogie exemplaire et exactitude technique pour un public non-spécialiste.  
Faiblesses : Manque de profondeur académique et d'appareil critique pour un usage en licence ou master.

**Professeur de la discipline** (citable avec réserves, 13.4/20, niveau licence)  
Forces : Pédagogie claire, architecture de défense cohérente et préconisations techniques (AES hybride, FDE, OAuth, Cryptomateur/VeraCrypt) largement exactes, avec un refus honnête du zéro risque.  
Faiblesses : Bibliographie essentiellement journalistique, sans normes (NIST, ISO 27001, RFC) ni sources académiques, et quelques affirmations absolues (indétectabilité des volumes cachés, impossibilité pour toute agence) qui dépassent le modèle de menace réel.

**Épistémologue** (citable avec réserves, 12.45/20, niveau vulgarisation)  
Forces : Le livre offre une progression pédagogique claire, des fondamentaux cryptographiques largement exacts et une honnêteté partielle sur l'impossibilité de la sécurité absolue et les limites du chiffrement de disque.  
Faiblesses : La bibliographie reste surtout littérature grand public sans citations dans le texte ni sources normatives ou académiques, et certaines affirmations sont présentées en absolu sans preuve ni distinction facteur/opinion.

**Pédagogue universitaire** (citable, 16.25/20, niveau licence)  
Forces : Excellente pédagogie qui articule correctement les concepts cryptographiques fondamentaux avec des protocoles opérationnels concrets et actuels.  
Faiblesses : La bibliographie repose sur des ouvrages de vulgarisation célèbres mais parfois datés, au détriment de normes techniques récentes (NIST, ANSSI) ou d'articles de recherche.

## Corrections pour une version académique

1. Intégrer des références normatives précises (NIST, ANSSI, RFC pertinents) avec citations intra-textuelles pour ancrer les recommandations dans un cadre vérifiable. *(Méthodologiste)*
2. Ajouter une section méthodologique explicite précisant la date de validité des conseils, les limites du modèle de menace retenu et les sources primaires des statistiques avancées. *(Méthodologiste)*
3. Nuancer certaines affirmations catégoriques (par ex. « mathématiquement indétectable » pour les volumes VeraCrypt) en précisant les conditions et les attaques par canaux auxiliaires qui peuvent les compromettre. *(Méthodologiste)*
4. Ajouter des références à des articles académiques récents (IEEE, ACM). *(Bibliothécaire universitaire)*
5. Intégrer des études de cas chiffrées sur l'efficacité des mesures préconisées. *(Bibliothécaire universitaire)*
6. Préciser les limites juridiques et éthiques du chiffrement selon les pays. *(Bibliothécaire universitaire)*
7. Compléter la bibliographie avec des références normatives et techniques (NIST SP 800-63/800-111, ISO/IEC 27001, RFC) et quelques travaux académiques (audits TrueCrypt, articles sur les canaux auxiliaires). *(Professeur de la discipline)*
8. Tempérer les affirmations absolues sur le chiffrement de disque et le déni de contenu en précisant le modèle de menace, les limites connues et la coercition légale possible. *(Professeur de la discipline)*
9. Corriger la métaphore de l'entropie présentée comme loi et sourcer les données sur la cybercriminalité afin de distinguer faits, estimations et recommandations. *(Professeur de la discipline)*
10. Ajouter des références normatives et évaluées par les pairs (NIST, ISO/IEC 27001, articles de conférences/revue) et ancrer chaque affirmation factuelle en note ou en citation. *(Épistémologue)*
11. Distinguer systématiquement faits vérifiables, recommandations liées à un modèle de menace et préférences d'auteur, en nuancant les formulations absolues. *(Épistémologue)*
12. Corriger les imprécisions conceptuelles (l'entropie comme simple métaphore, la déniabilité « mathématiquement indétectable ») et remplacer les entrées bibliographiques vagues par des références complètes. *(Épistémologue)*
13. Intégrer les références normatives institutionnelles (NIST SP 800-63B, recommandations ANSSI) pour ancrer les bonnes pratiques dans un cadre académique et professionnel standardisé. *(Pédagogue universitaire)*
14. Actualiser la section cryptographie en mentionnant explicitement les algorithmes post-quantiques et les standards récents (AES-GCM, ChaCha20-Poly1305) plutôt que de s'en tenir aux classiques RSA/AES génériques. *(Pédagogue universitaire)*
15. Ajouter une section méthodologique distinguant clairement le modèle de menace personnel du modèle entreprise pour éviter les généralisations abusives entre sécurité individuelle et organisationnelle. *(Pédagogue universitaire)*
