function test_mpc_stability()
cfg=paper_parameters('constant','maxmin',5); cfg.constant.maxSteps=30; cfg.verbose=false;
r=run_case(cfg); debug_checks(r);
assert(all(r.SOC<=1.001,'all')); assert(all(r.SOC>0,'all'));
fprintf('test_mpc_stability: PASS\n');
end
