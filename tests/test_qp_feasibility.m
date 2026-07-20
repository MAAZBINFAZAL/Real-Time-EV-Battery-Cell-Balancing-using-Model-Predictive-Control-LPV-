function test_qp_feasibility()
for name={'tracking','maxmin','spread'}
    cfg=paper_parameters('constant',name{1},5); cfg.verbose=false;
    x=zeros(2*cfg.N,1); x(1:2:end)=0.8;
    [u,info]=mpc_step(x,25*ones(cfg.p,1),zeros(cfg.N,1),cfg);
    assert(info.exitflag>0); assert(all(u<=2+1e-7) && all(u>=-2-1e-7));
end
fprintf('test_qp_feasibility: PASS\n');
end
