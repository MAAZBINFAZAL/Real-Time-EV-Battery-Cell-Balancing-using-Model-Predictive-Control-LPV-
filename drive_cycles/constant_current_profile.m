function profile = constant_current_profile(cfg)
%CONSTANT_CURRENT_PROFILE Constant discharge current scenario.
K=cfg.constant.maxSteps;
profile.time_s=(0:K-1)'*cfg.Ts;
profile.current_A=cfg.constant.currentA*ones(K,1);
profile.speed_mps=zeros(K,1);
profile.power_W=nan(K,1);
profile.distanceStep_m=zeros(K,1);
end
