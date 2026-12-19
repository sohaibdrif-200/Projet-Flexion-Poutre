function [freeDofs,fixedDofs] = beamDofs(N)
% Fixed-fixed boundary conditions: w=theta=0 at both end nodes.
nDof=2*(N+1);
fixedDofs=[1,2,nDof-1,nDof];
freeDofs=setdiff(1:nDof,fixedDofs);
end
