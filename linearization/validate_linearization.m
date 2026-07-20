function report = validate_linearization()
%VALIDATE_LINEARIZATION Compare analytic and numerical Jacobians.
cellParam=cell_parameters_variation(); cellParam=cellParam(3);
x=[0.62;0.035]; i=24; u=-0.4; Ts=1;
lin=linearize_cell_model(x,i,u,Ts,cellParam);
[An,Bn,Cn,Dn]=jacobian_numeric(x,i,u,Ts,cellParam);
report.AError=norm(lin.Ad-An,inf);
report.BError=norm(lin.Bd-Bn,inf);
report.CError=norm(lin.Cd-Cn,inf);
report.DError=abs(lin.Dd-Dn);
report.pass=max([report.AError report.BError report.CError report.DError])<5e-4;
end
