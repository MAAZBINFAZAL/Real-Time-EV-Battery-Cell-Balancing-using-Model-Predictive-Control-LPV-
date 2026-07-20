function [A,B,C,D] = compute_jacobians(s,Vp,i,u,Ts,params)
%COMPUTE_JACOBIANS Discrete LPV Jacobians for compatibility.
if nargin < 6 || isempty(params), params = cell_parameters_nominal(); end
lin=linearize_cell_model([s;Vp],i,u,Ts,params);
A=lin.Ad; B=lin.Bd; C=lin.Cd; D=lin.Dd;
end
