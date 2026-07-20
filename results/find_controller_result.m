function r = find_controller_result(results, controller)
%FIND_CONTROLLER_RESULT Find one controller result in a result cell array.
r = [];
for k = 1:numel(results)
    candidate = results{k};
    if strcmpi(char(candidate.cfg.controller),char(controller))
        r = candidate;
        return;
    end
end
error('Controller result not found: %s',char(controller));
end
