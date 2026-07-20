function [dRo,dRp,dCp] = ecm_parameter_derivatives(s,cellParam)
%ECM_PARAMETER_DERIVATIVES Stable numerical derivatives of lookup curves.
h = 1e-5;
sp = min(s+h,1); sm = max(s-h,0);
if sp == sm
    dRo=0; dRp=0; dCp=0; return;
end
[RoP,RpP,CpP] = ecm_parameters_from_soc(sp,cellParam);
[RoM,RpM,CpM] = ecm_parameters_from_soc(sm,cellParam);
dRo=(RoP-RoM)/(sp-sm);
dRp=(RpP-RpM)/(sp-sm);
dCp=(CpP-CpM)/(sp-sm);
end
