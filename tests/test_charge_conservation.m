function test_charge_conservation()
cfg=paper_parameters('constant','tracking',5); cfg.verbose=false;
x=zeros(2*cfg.N,1); x(1:2:end)=1;
[u,info]=mpc_step(x,cfg.constant.currentA*ones(cfg.p,1),zeros(cfg.N,1),cfg);
assert(abs(sum(u))<1e-7); assert(info.exitflag>0);
fprintf('test_charge_conservation: PASS\n');
end
