function wq = hermiteDeflection(u,P,xq)
% Evaluate FE displacement using cubic Hermite shape functions.
% The vector u uses upward-positive transverse displacement DOFs.
n=P.N; Le=P.L/n; wq=zeros(size(xq));
for j=1:numel(xq)
    xx=min(max(xq(j),0),P.L);
    e=min(floor(xx/Le)+1,n);
    r=(xx-(e-1)*Le)/Le;
    H=[1-3*r^2+2*r^3, ...
       Le*(r-2*r^2+r^3), ...
       3*r^2-2*r^3, ...
       Le*(-r^2+r^3)];
    dofs=[2*e-1,2*e,2*e+1,2*e+2];
    wq(j)=H*u(dofs);
end
end
