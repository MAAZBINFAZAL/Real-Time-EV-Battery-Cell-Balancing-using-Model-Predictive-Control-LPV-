function [xNext, v, aux] = battery_cell_nonlinear(x, iPack, uBalance, Ts, cellParam, noise)
%BATTERY_CELL_NONLINEAR Nonlinear second-order ECM, Eq. (3).

if nargin < 6 || isempty(noise), noise = [0;0]; end
s = x(1);
Vp = x(2);
[Ro,Rp,Cp] = ecm_parameters_from_soc(s,cellParam);
iCell = iPack + uBalance;

sDot = -cellParam.eta * iCell / (3600 * cellParam.C_Ah);
VpDot = -Vp/(Rp*Cp) + iCell/Cp;

xNext = x + Ts*[sDot;VpDot] + noise(:);
v = voc_from_soc(s) - Vp - iCell*Ro;

aux = struct('Voc',voc_from_soc(s),'Ro',Ro,'Rp',Rp,'Cp',Cp, ...
    'iCell',iCell,'sDot',sDot,'VpDot',VpDot);
end
