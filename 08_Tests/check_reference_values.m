% Basic numerical checks for the analytical reference case.
L=5; b=.20; h=.30; E=30e9; q=10e3;
I=b*h^3/12;
delta=q*L^4/(384*E*I);
assert(abs(I-4.5e-4)<1e-12,'Incorrect second moment of area.');
assert(abs(delta*1e3-1.2056327)<1e-5,'Unexpected analytical deflection.');
fprintf('Reference checks passed: I = %.6e m^4, delta = %.6f mm\n',I,delta*1e3);
