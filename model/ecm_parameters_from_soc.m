function [Ro, Rp, Cp] = ecm_parameters_from_soc(s, cellParam)
%ECM_PARAMETERS_FROM_SOC SOC-dependent ECM values for one cell.
%
% Fig. 3 publishes R_o, R_p and the product R_p*C_p. This function first
% reconstructs the nominal capacitance C_p = (R_p*C_p)/R_p and then applies
% the independent cell-to-cell R_p and C_p scale factors from Table I.

if nargin < 2 || isempty(cellParam)
    cellParam = cell_parameters_nominal();
end
sEval = min(max(s,0),1);

Ro0 = interp1(cellParam.socGrid, cellParam.RoGrid_Ohm, ...
    sEval, 'pchip');
Rp0 = interp1(cellParam.socGrid, cellParam.RpGrid_Ohm, ...
    sEval, 'pchip');

if isfield(cellParam,'TauGrid_s')
    tau0 = interp1(cellParam.socGrid, cellParam.TauGrid_s, ...
        sEval, 'pchip');
    Cp0 = tau0 ./ max(Rp0,1e-12);
else
    Cp0 = interp1(cellParam.socGrid, cellParam.CpGrid_F, ...
        sEval, 'pchip');
end

if isfield(cellParam,'RoScale'), Ro = Ro0 .* cellParam.RoScale; else, Ro = Ro0; end
if isfield(cellParam,'RpScale'), Rp = Rp0 .* cellParam.RpScale; else, Rp = Rp0; end
if isfield(cellParam,'CpScale'), Cp = Cp0 .* cellParam.CpScale; else, Cp = Cp0; end

Ro = max(Ro,1e-6);
Rp = max(Rp,1e-6);
Cp = max(Cp,1);
end
