function nominal = cell_parameters_nominal()
%CELL_PARAMETERS_NOMINAL Compatibility wrapper.
nominal = nominal_cell_parameters();
nominal.index = 0;
nominal.RoScale = 1;
nominal.RpScale = 1;
nominal.CpScale = 1;
end
