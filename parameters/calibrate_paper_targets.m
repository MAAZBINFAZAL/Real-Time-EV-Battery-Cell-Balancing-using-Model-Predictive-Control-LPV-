function calibration = calibrate_paper_targets(mode)
%CALIBRATE_PAPER_TARGETS Calibrate and checkpoint paper-reproduction targets.
%
% calibrate_paper_targets('quick'):
%   baseline + Table II + FTP p=5
%
% calibrate_paper_targets('full'):
%   baseline + Table II + FTP p=5,10,15
%
% This version saves a checkpoint after every completed calibration item.
% If MATLAB is stopped or the browser disconnects, running the same command
% again resumes from the last saved item instead of starting from zero.

if nargin < 1 || isempty(mode)
    mode = 'quick';
end
mode = lower(char(mode));
if ~ismember(mode, {'quick','full'})
    error('Mode must be ''quick'' or ''full''.');
end

init_project;
targets = paper_targets();
root = fileparts(fileparts(mfilename('fullpath')));
out = fullfile(root,'results','generated');
if ~isfolder(out), mkdir(out); end

checkpointFile = fullfile(out,'paper_calibration_checkpoint.mat');
finalFile = fullfile(out,'paper_calibration.mat');

% Resume an interrupted run when a checkpoint is available.
if isfile(checkpointFile)
    loaded = load(checkpointFile,'calibration');
    if isfield(loaded,'calibration')
        calibration = loaded.calibration;
        fprintf('Resuming calibration from checkpoint:\n%s\n',checkpointFile);
    else
        calibration = new_calibration(mode);
    end
else
    calibration = new_calibration(mode);
end

calibration.mode = mode;
if ~isfield(calibration,'weights') || ~isstruct(calibration.weights)
    calibration.weights = struct();
end
if ~isfield(calibration,'histories') || ~isstruct(calibration.histories)
    calibration.histories = struct();
end

% Baseline calibration.
if ~isfield(calibration,'constantCurrentA') || isempty(calibration.constantCurrentA)
    calibration.constantCurrentA = calibrate_constant_current( ...
        targets.constant.operationTime_s(1));
    save_checkpoint();
else
    fprintf('SKIP completed constant-current baseline: %.10g A\n', ...
        calibration.constantCurrentA);
end

if ~isfield(calibration,'ftpPowerScale') || isempty(calibration.ftpPowerScale)
    calibration.ftpPowerScale = calibrate_ftp_power_scale( ...
        targets.ftp.baselineDistance_m);
    save_checkpoint();
else
    fprintf('SKIP completed FTP power scale: %.10g\n', ...
        calibration.ftpPowerScale);
end

controllers = {'tracking','maxmin','spread'};

% Table II: constant-current, p=5.
for q = 1:numel(controllers)
    controller = controllers{q};
    key = 'p5';
    if has_weight(calibration,'constant',key,controller)
        fprintf('SKIP completed constant | %s | p=5 | R=%.12g\n', ...
            controller,calibration.weights.constant.p5.(controller));
        continue;
    end

    targetTime = targets.constant.operationTime_s(q+1);
    [w,h] = tune_controller_weight('constant',controller,5,targetTime, ...
        calibration,8);
    calibration.weights.constant.p5.(controller) = w;
    calibration.histories.constant.p5.(controller) = h;
    save_checkpoint();
end

% Table III: FTP. Quick mode tunes p=5; full mode tunes p=5,10,15.
if strcmpi(mode,'full')
    horizons = targets.ftp.horizons;
else
    horizons = 5;
end

for hIndex = 1:numel(horizons)
    p = horizons(hIndex);
    targetRow = find(targets.ftp.horizons == p,1);
    key = sprintf('p%d',p);

    for q = 1:numel(controllers)
        controller = controllers{q};
        if has_weight(calibration,'ftp',key,controller)
            fprintf('SKIP completed ftp | %s | p=%d | R=%.12g\n', ...
                controller,p,calibration.weights.ftp.(key).(controller));
            continue;
        end

        targetDistance = targets.ftp.distance_m(targetRow,q);
        [w,h] = tune_controller_weight('ftp',controller,p,targetDistance, ...
            calibration,5);
        calibration.weights.ftp.(key).(controller) = w;
        calibration.histories.ftp.(key).(controller) = h;
        save_checkpoint();
    end
end

calibration.completed = datestr(now,31);
save(finalFile,'calibration','-v7.3');
save(checkpointFile,'calibration','-v7.3');

fprintf('\nSaved final calibration:\n%s\n',finalFile);
fprintf('You may now run main_reproduce_all_figures_tables.\n');

    function save_checkpoint()
        calibration.lastCheckpoint = datestr(now,31);
        save(checkpointFile,'calibration','-v7.3');
        fprintf('Checkpoint saved: %s\n',checkpointFile);
    end
end

function calibration = new_calibration(mode)
calibration = struct();
calibration.created = datestr(now,31);
calibration.mode = mode;
calibration.weights = struct();
calibration.histories = struct();
end

function tf = has_weight(calibration,scenario,key,controller)
tf = isfield(calibration,'weights') && ...
    isfield(calibration.weights,scenario) && ...
    isfield(calibration.weights.(scenario),key) && ...
    isfield(calibration.weights.(scenario).(key),controller) && ...
    ~isempty(calibration.weights.(scenario).(key).(controller));
end
