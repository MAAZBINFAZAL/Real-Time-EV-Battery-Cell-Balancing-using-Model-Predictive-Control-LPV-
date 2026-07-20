function [Ro,Rp,Cp] = ecm_parameters(s,cellParam)
%ECM_PARAMETERS Compatibility wrapper.
if nargin < 2, cellParam = []; end
[Ro,Rp,Cp] = ecm_parameters_from_soc(s,cellParam);
end
