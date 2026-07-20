function [stop,reason] = termination_check(voltage,x,cfg)
%TERMINATION_CHECK Battery-pack stopping conditions.
soc=x(1:2:end);
if any(~isfinite([voltage(:);x(:)]))
    stop=true; reason='nonfinite';
elseif min(voltage)<cfg.vmin
    stop=true; reason='minimum_voltage';
elseif min(soc)<=0
    stop=true; reason='empty_soc';
else
    stop=false; reason='';
end
end
