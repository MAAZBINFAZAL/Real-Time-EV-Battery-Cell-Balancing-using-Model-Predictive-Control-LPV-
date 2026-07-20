function test_figure3_parameter_interpretation()
%TEST_FIGURE3_PARAMETER_INTERPRETATION Verify R_p*C_p is treated as time constant.

nominal = cell_parameters_nominal();
tau = nominal.RpGrid_Ohm .* nominal.CpGrid_F;
assert(isfield(nominal,'TauGrid_s'),'TauGrid_s is missing.');
assert(max(abs(tau-nominal.TauGrid_s)) < 1e-8, ...
    'C_p must be reconstructed from the plotted R_p*C_p time constant.');
assert(all(tau > 900 & tau < 1100), ...
    'Polarization time constant should be approximately 1000 s.');
assert(median(nominal.CpGrid_F) > 1e5, ...
    'Digitized values near 1000 must not be treated directly as farads.');
fprintf('test_figure3_parameter_interpretation: PASS\n');
end
