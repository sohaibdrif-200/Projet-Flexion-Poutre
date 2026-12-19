function [K,M,F,xNodes] = assembleBeam(P)
% Assemble Euler-Bernoulli beam stiffness, consistent mass and load.
% DOF ordering per node: [w, theta]. Positive transverse DOF is upward.
n=P.N; Le=P.L/n; nDof=2*(n+1);
K=zeros(nDof); M=zeros(nDof); F=zeros(nDof,1);
I=P.b*P.h^3/12; A=P.b*P.h;

for e=1:n
    ke=P.E*I/Le^3 * ...
       [12,       6*Le,    -12,       6*Le;
        6*Le, 4*Le^2,    -6*Le, 2*Le^2;
       -12,      -6*Le,     12,      -6*Le;
        6*Le, 2*Le^2,    -6*Le, 4*Le^2];

    me=P.rho*A*Le/420 * ...
       [156,       22*Le,  54,      -13*Le;
        22*Le, 4*Le^2,    13*Le,   -3*Le^2;
        54,        13*Le, 156,     -22*Le;
       -13*Le, -3*Le^2,  -22*Le,   4*Le^2];

    % Downward distributed load is negative under upward-positive DOFs.
    fe=-P.q*Le/2*[1; Le/6; 1; -Le/6];

    dofs=[2*e-1,2*e,2*e+1,2*e+2];
    K(dofs,dofs)=K(dofs,dofs)+ke;
    M(dofs,dofs)=M(dofs,dofs)+me;
    F(dofs)=F(dofs)+fe;
end
xNodes=linspace(0,P.L,n+1).';
end
