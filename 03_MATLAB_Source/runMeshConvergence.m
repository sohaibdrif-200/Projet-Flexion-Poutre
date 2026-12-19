function T = runMeshConvergence(P,meshList)
% Mesh convergence based on the maximum field error over the whole span.
% This avoids checking only midspan, which can coincide with a mesh node.
x=linspace(0,P.L,4001);
wExact=analyticDeflection(P,x);
deltaExact=max(abs(wExact));
nMesh=numel(meshList);
dFEM=zeros(nMesh,1); err=zeros(nMesh,1);
for k=1:nMesh
    Pk=P; Pk.N=meshList(k);
    [K,~,F,~]=assembleBeam(Pk);
    [free,~]=beamDofs(Pk.N);
    u=zeros(size(K,1),1);
    u(free)=K(free,free)\F(free);
    wFEM=hermiteDeflection(u,Pk,x);
    dFEM(k)=max(abs(wFEM));
    err(k)=max(abs(wFEM-wExact))/deltaExact*100;
end
T=table(meshList(:),dFEM*1e3,err, ...
    'VariableNames',{'NumberOfElements','MaximumDeflection_mm','MaximumFieldRelativeError_percent'});
end
