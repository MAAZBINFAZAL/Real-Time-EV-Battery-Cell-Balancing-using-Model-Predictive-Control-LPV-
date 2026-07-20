function nominal = nominal_cell_parameters()
%NOMINAL_CELL_PARAMETERS Nominal ECM data digitized from paper Fig. 3.
%
% IMPORTANT: the third panel of Fig. 3 is R_p*C_p [s], not C_p alone.
% Therefore C_p is reconstructed as tau_p/R_p. Treating the plotted values
% near 1000 as farads would incorrectly reduce the polarization time
% constant from roughly 1000 s to roughly 6 s.

nominal.eta = 1.0;
nominal.C_Ah = 12.22;
nominal.socGrid = (0:0.1:1).';

% R_o is plotted for SOC 0.1:0.1:0.9. Values at SOC 0 and 1 are held.
nominal.RoGrid_Ohm = 1e-3 * [ ...
    1.436; 1.436; 1.429; 1.429; 1.429; 1.416; ...
    1.409; 1.403; 1.409; 1.409; 1.409];

% R_p is plotted for SOC 0.1:0.1:1.0. Value at SOC 0 is held.
nominal.RpGrid_Ohm = 1e-3 * [ ...
    6.082; 6.082; 6.082; 6.006; 6.022; 6.046; ...
    5.900; 5.728; 6.058; 6.083; 6.236];

% Third panel of Fig. 3: polarization time constant tau_p = R_p*C_p [s].
nominal.TauGrid_s = [ ...
    998; 998; 998; 976; 989; 992; ...
    959; 934; 1014; 966; 1021];

% Compatibility field used by the rest of the model.
nominal.CpGrid_F = nominal.TauGrid_s ./ nominal.RpGrid_Ohm;
end
