function cells = cell_parameters_variation()
%CELL_PARAMETERS_VARIATION Create five heterogeneous cell structures.

nominal = nominal_cell_parameters();
variation = cell_variation_table();
N = numel(variation.C);
cells = repmat(nominal, N, 1);

for n = 1:N
    cells(n).index = n;
    cells(n).C_Ah = nominal.C_Ah * variation.C(n);
    cells(n).RoScale = variation.Ro(n);
    cells(n).RpScale = variation.Rp(n);
    cells(n).CpScale = variation.Cp(n);
end
end
