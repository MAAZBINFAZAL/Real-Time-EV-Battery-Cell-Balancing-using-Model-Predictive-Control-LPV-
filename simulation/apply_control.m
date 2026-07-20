function [xNext,v,aux] = apply_control(x,iPack,u,cfg)
%APPLY_CONTROL Apply balancing currents to nonlinear plant.
[xNext,v,aux]=battery_pack_step(x,iPack,u,cfg);
end
