function [stateNext,voltage] = nonlinear_pack_model(state,i,u,Ts,cells)
%NONLINEAR_PACK_MODEL Compatibility pack model.
if nargin < 5 || isempty(cells), cells = cell_parameters_variation(); end
cfg.N = numel(cells); cfg.Ts = Ts; cfg.cells = cells;
cfg.processNoiseSOCStd = 0; cfg.processNoiseVpStd = 0;
[stateNext,voltage] = battery_pack_step(state,i,u,cfg);
end
