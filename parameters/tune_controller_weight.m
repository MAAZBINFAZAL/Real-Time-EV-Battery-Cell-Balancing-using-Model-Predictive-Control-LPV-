function [bestWeight,history] = tune_controller_weight( ...
    scenario,controller,horizon,targetValue,calibration,maxIterations)
%TUNE_CONTROLLER_WEIGHT Tune one R weight against a published target.
%
% This version caches repeated weight evaluations. The earlier version
% reran the same expensive FTP simulation several times during each
% bisection iteration. Here, every distinct R value is simulated once.

if nargin < 6 || isempty(maxIterations), maxIterations = 11; end
scenario = lower(char(scenario));
controller = lower(char(controller));

history = table([],[],[], ...
    'VariableNames',{'Weight','Metric','AbsError'});
cacheWeights = [];
cacheMetrics = [];

lo = 1e-9;
hi = 1e1;

% Coarse logarithmic scan. Cache prevents duplicated endpoint runs.
scan = logspace(-9,1,9);
for q = 1:numel(scan)
    evaluate_cached(scan(q));
end

[~,bestIndex] = min(history.AbsError);
bestWeight = history.Weight(bestIndex);

% Bracket the current best using neighboring sampled weights.
[sortedWeights,order] = sort(history.Weight);
[~,location] = min(abs(log10(sortedWeights)-log10(bestWeight)));
left = max(location-1,1);
right = min(location+1,numel(sortedWeights));
lo = sortedWeights(left);
hi = sortedWeights(right);
metricLo = history.Metric(order(left));
metricHi = history.Metric(order(right));

for iteration = 1:maxIterations
    mid = sqrt(lo*hi);
    metricMid = evaluate_cached(mid);

    % Infer local monotonic direction from the bracket endpoints.
    if metricLo >= metricHi
        if metricMid >= targetValue
            lo = mid;
            metricLo = metricMid;
        else
            hi = mid;
            metricHi = metricMid;
        end
    else
        if metricMid <= targetValue
            lo = mid;
            metricLo = metricMid;
        else
            hi = mid;
            metricHi = metricMid;
        end
    end
end

[~,bestIndex] = min(history.AbsError);
bestWeight = history.Weight(bestIndex);
fprintf('%s | %s | p=%d | R=%.12g | target=%.4f | achieved=%.4f | error=%.4f\n', ...
    scenario,controller,horizon,bestWeight,targetValue, ...
    history.Metric(bestIndex),history.AbsError(bestIndex));

    function metric = evaluate_cached(weight)
        % Exact/log-space cache lookup for previously simulated R values.
        if ~isempty(cacheWeights)
            index = find(abs(log10(cacheWeights)-log10(weight)) < 1e-12,1);
            if ~isempty(index)
                metric = cacheMetrics(index);
                return;
            end
        end

        cfg = paper_parameters(scenario,controller,horizon,false);
        cfg.verbose = false;
        cfg.saveFigures = false;
        if isfield(calibration,'constantCurrentA')
            cfg.constant.currentA = calibration.constantCurrentA;
        end
        if isfield(calibration,'ftpPowerScale')
            cfg.ftp.powerScale = calibration.ftpPowerScale;
        end
        cfg.weights.(controller) = weight;

        result = run_case(cfg);
        if strcmpi(scenario,'constant')
            metric = result.operationTime_s;
        else
            metric = result.finalDistance_m;
        end

        cacheWeights(end+1,1) = weight; %#ok<AGROW>
        cacheMetrics(end+1,1) = metric; %#ok<AGROW>
        history = [history; table(weight,metric,abs(metric-targetValue), ...
            'VariableNames',history.Properties.VariableNames)]; %#ok<AGROW>
    end
end
