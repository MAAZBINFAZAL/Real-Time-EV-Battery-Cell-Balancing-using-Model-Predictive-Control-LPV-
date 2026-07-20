function result = run_case(cfg)
%RUN_CASE Simulate one scenario/controller/horizon combination.

rng(cfg.randomSeed,'twister');
if ~isfolder(cfg.outputFolder), mkdir(cfg.outputFolder); end
switch char(cfg.scenario)
    case 'constant', profile=constant_current_profile(cfg);
    case 'ftp', profile=ftp_cycle(cfg);
    otherwise, error('Unknown scenario.');
end
K=numel(profile.time_s); N=cfg.N;
x=zeros(2*N,1); x(1:2:end)=cfg.initialSOC; x(2:2:end)=cfg.initialVp;
uPrevious=zeros(N,1);

X=nan(2*N,K); V=nan(N,K); U=nan(N,K); I=nan(1,K);
solveTime=nan(1,K); slack=nan(1,K); distance=nan(1,K);
reason='maximum_steps'; last=K; cumulativeDistance=0;

for k=1:K
    [xNext,step]=step_simulation(x,uPrevious,k,profile,cfg);
    X(:,k)=x; V(:,k)=step.voltage; U(:,k)=step.u; I(k)=step.iPack;
    solveTime(k)=step.mpc.solveTime_s; slack(k)=step.mpc.slackVoltage;
    cumulativeDistance=cumulativeDistance+profile.distanceStep_m(k);
    distance(k)=cumulativeDistance;
    if step.stop
        reason=step.reason; last=k; break;
    end
    x=xNext; uPrevious=step.u;
end

result.cfg=cfg;
result.time_s=profile.time_s(1:last);
result.state=X(:,1:last);
result.SOC=X(1:2:end,1:last);
result.Vp=X(2:2:end,1:last);
result.voltage=V(:,1:last);
result.balancingCurrent=U(:,1:last);
result.packCurrent=I(1:last);
result.solveTime_s=solveTime(1:last);
result.voltageSlack=slack(1:last);
result.distance_m=distance(1:last);
result.terminationReason=reason;
result.operationTime_s=max(0,(last-1)*cfg.Ts);
result.finalDistance_m=distance(last);
result.metrics=compute_metrics(result);

if cfg.verbose
    fprintf('%-8s | %-8s | p=%d | time=%7.1f s | distance=%9.1f m | effort=%8.4f\n', ...
        char(cfg.scenario),char(cfg.controller),cfg.p,result.operationTime_s, ...
        result.finalDistance_m,result.metrics.meanBalancingEffort_A2);
end
end
