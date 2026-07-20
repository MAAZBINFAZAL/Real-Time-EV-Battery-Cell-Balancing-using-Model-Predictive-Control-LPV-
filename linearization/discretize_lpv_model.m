function [Ad,Bd,Cd,Dd] = discretize_lpv_model(Ac,Bc,Cc,Dc,Ts)
%DISCRETIZE_LPV_MODEL Forward-Euler discretization.
if nargin < 5, Ts=1; end
Ad=eye(size(Ac))+Ts*Ac;
Bd=Ts*Bc;
Cd=Cc;
Dd=Dc;
end
