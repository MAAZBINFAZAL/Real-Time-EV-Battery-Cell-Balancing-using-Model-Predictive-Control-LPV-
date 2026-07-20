function metrics = compute_metrics(result)
%COMPUTE_METRICS Compute paper-style performance indices.
metrics.operationTime_s=result.operationTime_s;
metrics.distance_m=result.finalDistance_m;
metrics.initialSOCSpread=max(result.SOC(:,1))-min(result.SOC(:,1));
metrics.finalSOCSpread=max(result.SOC(:,end))-min(result.SOC(:,end));
metrics.initialVoltageSpread=max(result.voltage(:,1))-min(result.voltage(:,1));
metrics.finalVoltageSpread=max(result.voltage(:,end))-min(result.voltage(:,end));
metrics.minimumVoltage=min(result.voltage,[],'all');
e=sum(result.balancingCurrent.^2,1);
metrics.meanBalancingEffort_A2=mean(e,'omitnan');
metrics.totalBalancingEffort_A2s=sum(e,'omitnan')*result.cfg.Ts;
metrics.meanSolveTime_ms=1e3*mean(result.solveTime_s,'omitnan');
metrics.maxSolveTime_ms=1e3*max(result.solveTime_s,[],'omitnan');
metrics.maxChargeConservationError_A=max(abs(sum(result.balancingCurrent,1)),[],'omitnan');
end
