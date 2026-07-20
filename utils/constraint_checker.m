function report=constraint_checker(result)
%CONSTRAINT_CHECKER Check control and voltage constraints.
report.maxCurrent=max(result.balancingCurrent,[],'all');
report.minCurrent=min(result.balancingCurrent,[],'all');
report.maxSumError=max(abs(sum(result.balancingCurrent,1)));
report.minVoltage=min(result.voltage,[],'all');
report.inputBoundsSatisfied=report.maxCurrent<=result.cfg.umax+1e-6 && ...
    report.minCurrent>=result.cfg.umin-1e-6;
report.chargeConservationSatisfied=report.maxSumError<1e-6;
end
