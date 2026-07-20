function lin = linearize_cell_model(xHat,iHat,uHat,Ts,cellParam)
%LINEARIZE_CELL_MODEL LPV Jacobians and Euler discretization, Eqs. (7)-(9).

s=xHat(1); Vp=xHat(2); iCell=iHat+uHat;
[Ro,Rp,Cp]=ecm_parameters_from_soc(s,cellParam);
[dRo,dRp,dCp]=ecm_parameter_derivatives(s,cellParam);

dTauInv = -(dRp*Cp + Rp*dCp)/(Rp*Cp)^2;
dF2ds = -Vp*dTauInv - iCell*dCp/(Cp^2);

Ac=[0 0; dF2ds -1/(Rp*Cp)];
Bc=[-cellParam.eta/(3600*cellParam.C_Ah); 1/Cp];
Ec=Bc;
Cc=[(-3.8246*s + 3.6775) - iCell*dRo, -1];
Dc=-Ro;
Fc=-Ro;

lin.Ac=Ac; lin.Bc=Bc; lin.Ec=Ec; lin.Cc=Cc; lin.Dc=Dc; lin.Fc=Fc;
lin.Ad=eye(2)+Ts*Ac;
lin.Bd=Ts*Bc;
lin.Ed=Ts*Ec;
lin.Cd=Cc;
lin.Dd=Dc;
lin.Fd=Fc;
lin.f0=[-cellParam.eta*iCell/(3600*cellParam.C_Ah); ...
        -Vp/(Rp*Cp)+iCell/Cp];
lin.g0=voc_from_soc(s)-Vp-iCell*Ro;
end
