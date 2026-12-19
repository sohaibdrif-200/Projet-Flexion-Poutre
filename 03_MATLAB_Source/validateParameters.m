function validateParameters(P)
% Validate physical input data before assembling the beam model.
required = {'L','b','h','E','q','N'};
for k=1:numel(required)
    assert(isfield(P,required{k}), ...
        'Missing parameter: %s',required{k});
end
assert(P.L>0 && P.b>0 && P.h>0 && P.E>0 && P.q>=0, ...
    'L, b, h and E must be positive; q must be nonnegative.');
assert(P.N>=2 && mod(P.N,1)==0, ...
    'The number of elements N must be an integer >= 2.');
end
