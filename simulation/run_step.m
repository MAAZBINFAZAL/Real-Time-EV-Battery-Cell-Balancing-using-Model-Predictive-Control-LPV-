function [xNext,step]=run_step(x,uPrevious,k,profile,cfg)
%RUN_STEP Compatibility wrapper.
[xNext,step]=step_simulation(x,uPrevious,k,profile,cfg);
end
