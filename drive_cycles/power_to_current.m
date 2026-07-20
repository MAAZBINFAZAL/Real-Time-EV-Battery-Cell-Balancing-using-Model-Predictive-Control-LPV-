function iCell = power_to_current(powerW,x,u,cfg)
%POWER_TO_CURRENT Convert full-vehicle battery power to per-cell current.
%
% The paper simulates five heterogeneous cells, while the requested power
% corresponds to a complete EV traction pack. The five-cell string is
% therefore repeated to represent cfg.ftp.fullPackSeriesCells and divided
% among cfg.ftp.parallelStrings parallel strings.
%
% Full-pack equation:
%   P = Ipack * (V0pack - Rpack * Ipack)
% The returned current is the current through one parallel cell/string.

N = cfg.N;
cellOpenV = zeros(N,1);
cellRo = zeros(N,1);

for n = 1:N
    idx = 2*n-1:2*n;
    s = x(idx(1));
    Vp = x(idx(2));
    [Ro,~,~] = ecm_parameters_from_soc(s,cfg.cells(n));
    cellRo(n) = Ro;
    cellOpenV(n) = voc_from_soc(s) - Vp - u(n)*Ro;
end

seriesScale = cfg.ftp.fullPackSeriesCells / N;
parallelStrings = max(cfg.ftp.parallelStrings,1);

V0pack = seriesScale * sum(cellOpenV);
Rseries = seriesScale * sum(cellRo) * cfg.ftp.packResistanceMultiplier;
Rpack = Rseries / parallelStrings;

if Rpack < 1e-12
    iPackTotal = powerW / max(abs(V0pack),1e-6);
else
    discriminant = V0pack^2 - 4*Rpack*powerW;
    if discriminant < 0
        % Requested traction power exceeds the instantaneous maximum power.
        % Use the maximum-power-point current instead of producing NaN.
        iPackTotal = V0pack/(2*Rpack);
    else
        iPackTotal = (V0pack - sqrt(discriminant))/(2*Rpack);
    end
end

iCell = iPackTotal / parallelStrings;
iCell = min(max(iCell,cfg.ftp.maxChargeCurrentA), ...
    cfg.ftp.maxDischargeCurrentA);
end
