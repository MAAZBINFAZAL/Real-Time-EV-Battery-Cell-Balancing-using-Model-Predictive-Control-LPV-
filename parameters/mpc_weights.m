function weights = mpc_weights(scenario, horizon)
%MPC_WEIGHTS Tunable input weights for the three paper objectives.

if nargin < 1, scenario = 'constant'; end
if nargin < 2, horizon = 5; end

switch lower(scenario)
    case 'constant'
        weights.tracking = 2.0e-4;
        weights.maxmin   = 2.5e-3;
        weights.spread   = 1.0e-3;
    case 'ftp'
        weights.tracking = 1.0e-3;
        weights.maxmin   = 2.0e-2;
        weights.spread   = 2.0e-2;
    otherwise
        error('Unknown scenario: %s', scenario);
end

% Preserve a comparable input penalty when the horizon changes.
scale = max(horizon, 1) / 5;
weights.tracking = weights.tracking * scale;
weights.maxmin   = weights.maxmin * scale;
weights.spread   = weights.spread * scale;
weights.softVoltage = 1e7;
weights.regularization = 1e-10;
end
