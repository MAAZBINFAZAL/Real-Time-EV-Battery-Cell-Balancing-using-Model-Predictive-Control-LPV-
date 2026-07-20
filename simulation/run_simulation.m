function varargout = run_simulation(scenario,controller,horizon)
%RUN_SIMULATION Main compatibility interface.
if nargin<1, scenario='constant'; end
if nargin<2, controller='maxmin'; end
if nargin<3, horizon=5; end
result=run_case(paper_parameters(scenario,controller,horizon));
if nargout<=1
    varargout={result};
else
    varargout={result.SOC,result.voltage,result.balancingCurrent,result.cfg.Ts};
end
end
