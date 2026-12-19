# Errata et points de vérification scientifique

Le PDF mathématique source est conservé sans modification dans `01_Mathematical_Study/source_documents/Mathematical_Study_Source.pdf`. Les points ci-dessous doivent être appliqués lors de toute reprise ou présentation du raisonnement.

1. **Régularité : relation correcte entre moment et courbure.** Avec `M = a w''`, on a nécessairement `w'' = M/a` (et non `w'' = a M`). Pour établir `w'' ∈ H²`, on utilise `1/a ∈ W^{2,∞}` lorsque `a ∈ W^{2,∞}` et `a ≥ a₀ > 0`.
2. **Convention de signe.** Le rapport mathématique source prend le déplacement et la charge positifs vers le bas. Le code MATLAB prend le déplacement positif vers le haut. Il faut donc comparer les champs avec le signe adapté ou comparer leurs valeurs absolues ; ne pas mélanger les conventions dans un même bilan.
3. **Portée du modèle.** Le calcul représente une poutre d’Euler–Bernoulli linéaire, homogène et non fissurée. Il ne remplace pas le dimensionnement réglementaire d’une poutre en béton armé, qui nécessiterait notamment les armatures, les états limites, les effets différés et les vérifications de résistance.
4. **Vue 3D.** La représentation 3D est une extrusion visuelle du déplacement de poutre 1D ; elle n’est pas une analyse par éléments finis 3D du volume en béton.
5. **Reproductibilité MATLAB.** Le code source et les scripts de tests sont fournis. L’exécution effective nécessite MATLAB ; les fichiers de ce dépôt doivent être relancés dans MATLAB pour régénérer localement les tableaux et figures.
