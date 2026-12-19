function w = analyticDeflection(P,x)
% Exact Euler-Bernoulli deflection for a fixed-fixed beam under UDL.
% Downward displacement is negative.
I = P.b*P.h^3/12;
w = -P.q .* x.^2 .* (P.L-x).^2 ./ (24*P.E*I);
end
