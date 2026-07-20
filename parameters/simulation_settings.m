function cfg = simulation_settings(scenario, controller, horizon)
%SIMULATION_SETTINGS Compatibility wrapper for paper_parameters.
if nargin < 1, scenario = 'constant'; end
if nargin < 2, controller = 'tracking'; end
if nargin < 3, horizon = 5; end
cfg = paper_parameters(scenario, controller, horizon);
end
