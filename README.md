# Projet M116 — Flexion d’une poutre d’Euler–Bernoulli encastrée | ENSMR

**Projet de groupe — Génie civil et minier — MATLAB / éléments finis**

Ce dépôt rassemble l’étude mathématique, la formulation variationnelle, l’analyse de Lax–Milgram, la solution analytique, la méthode des éléments finis d’Hermite, les sources MATLAB, les résultats de référence et le rapport scientifique.

## Équipe

- Adnane Dibi
- Mohamed Issaad
- Sohaib Drif
- Ilyass Abouabdellah

**Établissement :** École Nationale Supérieure des Mines de Rabat (ENSMR)  
**Encadrant indiqué dans le document mathématique de référence :** Pr. Imad El Harraki  
**Module :** M116 — Équations aux dérivées partielles et analyse fonctionnelle

## Parcours conseillé

1. Lire `01_Mathematical_Study/Mathematical_Model.md` et les deux documents sources.
2. Étudier `02_Numerical_Method/Euler_Bernoulli_FEM.md` et `Convergence_Study.md`.
3. Exécuter MATLAB depuis la racine :

```matlab
addpath('03_MATLAB_Source');
main
```

4. Ouvrir `03_MATLAB_Source/InteractiveSimulator.m` pour le simulateur interactif.
5. Consulter les figures dans `05_Interactive_Interface/Screenshots/` et les résultats produits dans `04_Simulation_Results/`.
6. Consulter le rapport compilé dans `06_Scientific_Report/compiled/rapport.pdf` et sa source LaTeX `06_Scientific_Report/main.tex`.

## Cas numérique de référence

| Paramètre | Symbole | Valeur |
|---|---:|---:|
| Longueur | $L$ | 5 m |
| Largeur | $b$ | 0,20 m |
| Hauteur | $h$ | 0,30 m |
| Module d’Young | $E$ | 30 GPa |
| Charge uniforme | $q$ | 10 kN/m |
| Nombre d’éléments | $N$ | 20 |
| Conditions aux limites | — | Encastrée–encastrée |

Pour une section rectangulaire, $I=bh^3/12=4,5\times10^{-4}\,\mathrm{m}^4$. La solution analytique de référence est

$$w(x)=\frac{q x^2(L-x)^2}{24EI},\qquad \delta_{\max}=\frac{qL^4}{384EI}\approx1,205633\;\mathrm{mm}.$$

## Organisation du dépôt

- `01_Mathematical_Study/` : modèle, hypothèses et documents originaux.
- `02_Numerical_Method/` : éléments finis d’Hermite et convergence.
- `03_MATLAB_Source/` : code MATLAB modulaire, simulateur et Live Script.
- `04_Simulation_Results/` : répertoire de sortie des figures et tableaux.
- `05_Interactive_Interface/` : captures des visualisations.
- `06_Scientific_Report/` : source LaTeX, bibliographie et rapport PDF.
- `07_Examples/` : cas de référence.
- `08_Tests/` : vérifications numériques.
- `09_Group_Organization/` : répartition des tâches et méthode de collaboration.

## Répartition du travail proposée

Voir `09_Group_Organization/Repartition_du_travail.md`. Cette répartition est une proposition de coordination ; chaque membre doit relire et être capable de défendre l’ensemble du modèle.

## Convention de signe

Le document mathématique de référence prend le déplacement et la charge positifs vers le bas. L’implémentation MATLAB prend le déplacement transversal positif vers le haut : une charge descendante produit donc un déplacement négatif. Les valeurs absolues des flèches sont identiques.

## Hypothèses et limites

Le modèle d’Euler–Bernoulli suppose une poutre élancée, de petites déformations, un comportement élastique linéaire et l’absence de fissuration. Le cisaillement, le ferraillage explicite, le fluage, le retrait et les non-linéarités ne sont pas modélisés. La vue 3D est une extrusion graphique du champ de déplacement 1D, pas un calcul EF volumique. Le projet constitue une étude académique et non une note de dimensionnement réglementaire d’une poutre réelle en béton armé.

## Ressources

Les deux PDF originaux sont conservés dans `01_Mathematical_Study/source_documents/`. Le Live Script fourni est inclus dans `03_MATLAB_Source/`.
