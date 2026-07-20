function [sNext,VpNext,v] = nonlinear_cell_model(s,Vp,i,u,Ts,params)
%NONLINEAR_CELL_MODEL Compatibility interface used by the original project.
if nargin < 6 || isempty(params), params = cell_parameters_nominal(); end
[xNext,v] = battery_cell_nonlinear([s;Vp],i,u,Ts,params,[0;0]);
sNext = xNext(1);
VpNext = xNext(2);
end
