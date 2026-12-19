# Mesh convergence study | Étude de convergence du maillage

The script `runMeshConvergence.m` evaluates the midspan deflection for several meshes (5, 10, 20, 40 and 80 elements) and compares it with the closed-form analytical value

\[
\delta_{\max}=\frac{qL^4}{384EI}.
\]

The field-based relative error is evaluated on a dense set of points over the complete span (not only at midspan, which may coincide with a mesh node):

\[
e_N=\frac{\max_{x\in[0,L]}|w_{\mathrm{FEM},N}(x)-w_{\mathrm{exact}}(x)|}{\max_{x\in[0,L]}|w_{\mathrm{exact}}(x)|}\times100\%.
\]

Le tableau `mesh_convergence.csv` est généré à l'exécution de `main.m`. Les valeurs ne doivent pas être annoncées comme résultats vérifiés avant exécution du code dans MATLAB.
