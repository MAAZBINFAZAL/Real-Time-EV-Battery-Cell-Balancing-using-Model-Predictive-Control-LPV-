function v = measurement_model(x, iPack, uBalance, cellParam)
%MEASUREMENT_MODEL Terminal voltage, Eq. (3c).
s = x(1);
Vp = x(2);
[Ro,~,~] = ecm_parameters_from_soc(s,cellParam);
v = voc_from_soc(s) - Vp - (iPack + uBalance) .* Ro;
end
