# Numerical formulation | Formulation numérique

## English

The beam is divided into `N` two-node Euler–Bernoulli elements. Each node has two degrees of freedom: transverse displacement and rotation. Cubic Hermite interpolation is used to ensure continuity of displacement and slope.

For an element of length `Le`, the bending stiffness matrix is

\[
K_e=\frac{EI}{L_e^3}
\begin{bmatrix}
12&6L_e&-12&6L_e\\
6L_e&4L_e^2&-6L_e&2L_e^2\\
-12&-6L_e&12&-6L_e\\
6L_e&2L_e^2&-6L_e&4L_e^2
\end{bmatrix}.
\]

The consistent nodal load vector for a downward uniform load `q`, with upward-positive displacement degrees of freedom, is

\[
f_e=-\frac{qL_e}{2}
\begin{bmatrix}1&L_e/6&1&-L_e/6\end{bmatrix}^{T}.
\]

The fixed-fixed boundary conditions are imposed by setting displacement and rotation to zero at both end nodes. The reduced linear system is solved for the free degrees of freedom.

## Français

La poutre est discrétisée en `N` éléments d'Euler–Bernoulli à deux nœuds. Chaque nœud possède deux degrés de liberté : le déplacement transversal et la rotation. L'interpolation cubique d'Hermite assure la continuité du déplacement et de la pente.

La matrice de rigidité élémentaire et le vecteur de charge cohérent sont donnés ci-dessus. Dans l'implémentation, les déplacements verticaux positifs sont orientés vers le haut ; une charge descendante produit donc des déplacements négatifs.

Les conditions d'encastrement imposent un déplacement et une rotation nuls aux deux extrémités.
