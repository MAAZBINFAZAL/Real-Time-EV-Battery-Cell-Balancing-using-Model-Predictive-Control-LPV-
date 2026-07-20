function calibration = resume_from_interrupted_calibration()
%RESUME_FROM_INTERRUPTED_CALIBRATION Seed completed work and resume FTP tuning.
%
% Use this once after the interrupted run shown in the console. The values
% below are genuine outputs already produced by that run, not paper values.

init_project;
root = fileparts(mfilename('fullpath'));
out = fullfile(root,'results','generated');
if ~isfolder(out), mkdir(out); end
checkpointFile = fullfile(out,'paper_calibration_checkpoint.mat');

calibration = struct();
calibration.created = datestr(now,31);
calibration.mode = 'full';
calibration.constantCurrentA = 24.77539062;
calibration.ftpPowerScale = 1.0393741122;
calibration.weights = struct();
calibration.histories = struct();

% Completed constant-current controller weights from the interrupted run.
calibration.weights.constant.p5.tracking = 0.000352269465147;
calibration.weights.constant.p5.maxmin = 1e-9;
calibration.weights.constant.p5.spread = 0.0020814183307;
calibration.lastCheckpoint = datestr(now,31);

save(checkpointFile,'calibration','-v7.3');
fprintf('Seeded checkpoint from completed console results:\n%s\n',checkpointFile);
fprintf('Resuming with the remaining FTP p=5,10,15 calibrations...\n');

calibration = calibrate_paper_targets('full');
end
