function [Ad,Bd,Cd,Dd] = discretize_lpv(Ac,Bc,Cc,Dc,Ts)
%DISCRETIZE_LPV Compatibility wrapper.
[Ad,Bd,Cd,Dd]=discretize_lpv_model(Ac,Bc,Cc,Dc,Ts);
end
