function allResults=main_calibrated_reproduction()
%MAIN_CALIBRATED_REPRODUCTION Calibrate unpublished loads, then run cases.
init_project;
constantCurrent=calibrate_constant_current(1527);
ftpScale=calibrate_ftp_power_scale(110949);
controllers={'none','tracking','maxmin','spread'};
for q=1:numel(controllers)
    cfg=paper_parameters('constant',controllers{q},5);
    cfg.constant.currentA=constantCurrent;
    allResults.constant{q}=run_case(cfg);
end
for p=[5 10 15]
    key=sprintf('p%d',p);
    for q=1:numel(controllers)
        cfg=paper_parameters('ftp',controllers{q},p);
        cfg.ftp.powerScale=ftpScale;
        allResults.ftp.(key){q}=run_case(cfg);
    end
end
root=fileparts(fileparts(mfilename('fullpath')));
out=fullfile(root,'results','generated'); if ~isfolder(out), mkdir(out); end
save(fullfile(out,'calibrated_reproduction.mat'),'allResults','constantCurrent','ftpScale','-v7.3');
end
