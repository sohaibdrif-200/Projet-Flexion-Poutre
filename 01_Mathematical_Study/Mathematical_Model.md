# Mathematical model | Modèle mathématique

This note summarizes the mathematical framework developed in the supplied 19-page M116 report. The original PDF is preserved in `source_documents/Mathematical_Study_Source.pdf`; it remains the authoritative detailed derivation.

## 1. Physical assumptions | Hypothèses physiques

- Slender Euler–Bernoulli beam on \((0,L)\).
- Small displacements and small rotations.
- Linear elastic material behaviour.
- Cross-sections remain plane and normal to the neutral axis.
- Flexural rigidity \(a(x)=E(x)I(x)\) is bounded and uniformly positive:
  \(0<a_0\leq a(x)\leq a_1\) almost everywhere.
- Both ends are clamped.

## 2. Strong formulation | Formulation forte

The supplied mathematical report uses the downward-positive convention for \(w\) and \(q\). With \(M(x)=a(x)w''(x)\), the governing equation is

\[
(a(x)w''(x))''=q(x),\quad 0<x<L,
\]

with clamped boundary conditions

\[
w(0)=w'(0)=w(L)=w'(L)=0.
\]

The MATLAB code uses upward-positive transverse displacement, so downward deflection is negative. This is only a sign-convention change; magnitudes are identical.

## 3. Weak formulation | Formulation variationnelle

Define

\[
V=H_0^2(0,L)=\{v\in H^2(0,L):v(0)=v'(0)=v(L)=v'(L)=0\}.
\]

Find \(w\in V\) such that, for all \(v\in V\),

\[
\boxed{\int_0^L a(x)w''(x)v''(x)\,dx
=\int_0^L q(x)v(x)\,dx.}
\]

The bilinear form is \(A(u,v)=\int_0^L a u''v''\,dx\), and the linear functional is \(F(v)=\int_0^L qv\,dx\).

## 4. Well-posedness | Bien-posé

If \(a\in L^\infty(0,L)\) and \(0<a_0\le a(x)\le a_1\) almost everywhere, then

\[
|A(u,v)|\le a_1\|u''\|_{L^2}\|v''\|_{L^2},
\qquad
A(v,v)\ge a_0\|v''\|_{L^2}^2.
\]

Together with the Poincaré–Steklov inequality on \(H_0^2(0,L)\), the load functional is continuous. The Lax–Milgram theorem therefore gives a unique weak solution.

For the stronger regularity conclusion \(w\in H^4(0,L)\), the source report assumes additional regularity, such as \(a\in W^{2,\infty}(0,L)\), and \(q\in L^2(0,L)\).

## 5. Constant-rigidity reference case | Cas de référence

For constant \(E\), constant rectangular section and a uniform load, the fixed-fixed analytical displacement magnitude is

\[
|w(x)|=\frac{q x^2(L-x)^2}{24EI},
\qquad
\delta_{\max}=\frac{qL^4}{384EI}.
\]

For the reference values \(L=5\,\mathrm{m}\), \(b=0.20\,\mathrm{m}\), \(h=0.30\,\mathrm{m}\), \(E=30\,\mathrm{GPa}\), \(q=10\,\mathrm{kN/m}\),

\[
I=\frac{bh^3}{12}=4.5\times10^{-4}\,\mathrm{m}^4,
\qquad
\delta_{\max}\approx1.205633\,\mathrm{mm}.
\]

The sign of \(w\) in the code is negative for downward displacement.
