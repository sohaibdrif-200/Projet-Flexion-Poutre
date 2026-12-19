function T = runScenarios(P)
% Seven one-factor-at-a-time scenarios using the analytical formula.
names=["Load -50%";"Reference";"Load +50%"; ...
       "Young modulus -50%";"Young modulus +50%"; ...
       "Second moment I -50%";"Second moment I +50%"];
qFactor=[.5;1;1.5;1;1;1;1];
EFactor=[1;1;1;.5;1.5;1;1];
IFactor=[1;1;1;1;1;.5;1.5];
d=zeros(7,1);
I0=P.b*P.h^3/12;
for k=1:7
    d(k)=P.q*qFactor(k)*P.L^4 / ...
        (384*(P.E*EFactor(k))*(I0*IFactor(k)));
end
variation=100*(d/d(2)-1);
T=table(names,qFactor,EFactor,IFactor,d*1e3,variation, ...
    'VariableNames',{'Scenario','LoadFactor','YoungModulusFactor', ...
    'InertiaFactor','MaximumDeflection_mm','Variation_percent'});
end
