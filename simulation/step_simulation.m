function [xNext,step] = step_simulation(x,uPrevious,k,profile,cfg)
%STEP_SIMULATION Perform one controller/plant iteration.

switch char(cfg.scenario)
    case 'constant'
        iPack=profile.current_A(k);
        iPreview=iPack*ones(cfg.p,1);
    case 'ftp'
        iPack=power_to_current(profile.power_W(k),x,uPrevious,cfg);
        if cfg.useLoadPreview
            ids=min(k+(0:cfg.p-1),numel(profile.power_W));
            iPreview=zeros(cfg.p,1);
            for j=1:cfg.p
                iPreview(j)=power_to_current(profile.power_W(ids(j)),x,uPrevious,cfg);
            end
        else
            iPreview=iPack*ones(cfg.p,1);
        end
    otherwise
        error('Unknown scenario: %s',cfg.scenario);
end

[u,mpcInfo]=mpc_step(x,iPreview,uPrevious,cfg);
if strcmp(char(cfg.scenario),'ftp')
    iPack=power_to_current(profile.power_W(k),x,u,cfg);
end
[xNext,voltage,aux]=apply_control(x,iPack,u,cfg);
[stop,reason]=termination_check(voltage,x,cfg);
step=struct('u',u,'iPack',iPack,'voltage',voltage,'mpc',mpcInfo, ...
    'stop',stop,'reason',reason,'aux',{aux});
end
