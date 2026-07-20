function run_all_tests()
%RUN_ALL_TESTS Execute project unit and integration tests.
init_project;
test_battery_model;
test_figure3_parameter_interpretation;
test_ftp_profile_structure;
test_linearization;
test_charge_conservation;
test_qp_feasibility;
test_mpc_stability;
fprintf('\nAll tests passed.\n');
end
