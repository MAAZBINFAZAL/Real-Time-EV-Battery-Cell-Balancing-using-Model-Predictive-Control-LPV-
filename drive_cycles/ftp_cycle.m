function profile = ftp_cycle(cfg)
%FTP_CYCLE Repeated FTP-75 speed trace and reconstructed battery power.
%
% The supplied EPA trace omits the official ten-minute soak separating the
% first 1,372 s from the hot-start segment. When requested by the project
% configuration, this function inserts a 600 s zero-speed soak so that the
% base profile has the same approximately 2,475 s structure shown in Fig. 9.
%
% Requested battery power is generated from the speed trace using the
% project's longitudinal vehicle model. It is therefore a reproducible
% reconstruction; the paper's original higher-level MPC power trace is not
% published.

thisFolder = fileparts(mfilename('fullpath'));
data = readmatrix(fullfile(thisFolder,'ftp75_epa.csv'),'NumHeaderLines',1);
vRaw = data(:,2) * 0.44704;

includeSoak = isfield(cfg.ftp,'includeTenMinuteSoak') && ...
    cfg.ftp.includeTenMinuteSoak;

if includeSoak && numel(vRaw) > 1373
    splitIndex = 1373; % MATLAB samples corresponding to t = 0:1372 s
    vBase = [vRaw(1:splitIndex); zeros(600,1); vRaw(splitIndex+1:end)];
else
    vBase = vRaw;
end

tBase = (0:numel(vBase)-1)' * cfg.Ts;

% One-second longitudinal power reconstruction.
aBase = [0; diff(vBase)] / cfg.Ts;
Froll = cfg.ftp.vehicleMassKg * cfg.ftp.gravity * ...
    cfg.ftp.rollingResistance;
Faero = 0.5 * cfg.ftp.airDensity * cfg.ftp.dragAreaM2 .* vBase.^2;
Finertia = cfg.ftp.vehicleMassKg .* aBase;
Pwheel = (Froll + Faero + Finertia) .* vBase;

Pbat = zeros(size(Pwheel));
traction = Pwheel >= 0;
Pbat(traction) = Pwheel(traction) / cfg.ftp.driveEfficiency;
Pbat(~traction) = Pwheel(~traction) * cfg.ftp.regenEfficiency;
Pbat = (Pbat + cfg.ftp.auxiliaryPowerW) * cfg.ftp.powerScale;

K = cfg.ftp.maxSteps;
idx = mod((0:K-1)', numel(tBase)) + 1;
profile.time_s = (0:K-1)' * cfg.Ts;
profile.speed_mps = vBase(idx);
profile.power_W = Pbat(idx);
profile.distanceStep_m = profile.speed_mps * cfg.Ts;
profile.baseTime_s = tBase;
profile.baseSpeed_mps = vBase;
profile.basePower_W = Pbat;
profile.source = ['EPA FTP-75 speed schedule with reconstructed 600 s soak; ' ...
    'longitudinal vehicle-power model'];
end
