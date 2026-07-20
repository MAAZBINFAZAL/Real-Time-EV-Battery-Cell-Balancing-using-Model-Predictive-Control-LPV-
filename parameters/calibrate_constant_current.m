function currentA = calibrate_constant_current(targetTime_s)
%CALIBRATE_CONSTANT_CURRENT Match the paper's no-balancing operation time.
if nargin<1, targetTime_s=1527; end

lo=10; hi=50;
bestCurrent=nan; bestError=inf;
for iteration=1:22
    mid=(lo+hi)/2;
    cfg=paper_parameters('constant','none',5,false);
    cfg.constant.currentA=mid;
    cfg.verbose=false;
    cfg.saveFigures=false;
    r=run_case(cfg);
    currentError=abs(r.operationTime_s-targetTime_s);
    if currentError<bestError
        bestError=currentError;
        bestCurrent=mid;
    end
    if r.operationTime_s>targetTime_s
        lo=mid; % increase load to shorten operation
    else
        hi=mid;
    end
end
currentA=bestCurrent;
fprintf('Calibrated constant current: %.8f A; target %.1f s; error %.1f s\n', ...
    currentA,targetTime_s,bestError);
end
