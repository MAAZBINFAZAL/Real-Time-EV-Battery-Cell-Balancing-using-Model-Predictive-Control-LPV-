function scale = calibrate_ftp_power_scale(targetDistance_m)
%CALIBRATE_FTP_POWER_SCALE Match the no-balancing FTP distance.
if nargin<1, targetDistance_m=110949; end

lo=0.01;
hi=1.0;
[dLo,~]=evaluate_scale(lo);
[dHi,~]=evaluate_scale(hi);

% Establish a bracket: low scale should travel farther than the target,
% high scale should travel less than the target.
while dLo < targetDistance_m && lo > 1e-6
    lo=lo/2;
    [dLo,~]=evaluate_scale(lo);
end
while dHi > targetDistance_m && hi < 1e4
    hi=hi*2;
    [dHi,~]=evaluate_scale(hi);
end

bestScale=lo;
bestError=abs(dLo-targetDistance_m);
for iteration=1:24
    mid=sqrt(lo*hi);
    [distance,~]=evaluate_scale(mid);
    err=abs(distance-targetDistance_m);
    if err<bestError
        bestError=err;
        bestScale=mid;
    end
    if distance>targetDistance_m
        lo=mid; % increase load to reduce range
    else
        hi=mid;
    end
end

scale=bestScale;
fprintf('Calibrated FTP power scale: %.10f; target %.1f m; error %.1f m\n', ...
    scale,targetDistance_m,bestError);

    function [distance,r] = evaluate_scale(candidate)
        cfg=paper_parameters('ftp','none',5,false);
        cfg.ftp.powerScale=candidate;
        cfg.verbose=false;
        cfg.saveFigures=false;
        r=run_case(cfg);
        distance=r.finalDistance_m;
    end
end
