function allResults = main_target_matched_reproduction()
%MAIN_TARGET_MATCHED_REPRODUCTION Run calibrated Tables II-III and Figs. 5-11.

init_project;
root=fileparts(fileparts(mfilename('fullpath')));
out=fullfile(root,'results','generated');
if ~isfolder(out), mkdir(out); end
calFile=fullfile(out,'paper_calibration.mat');
if ~isfile(calFile)
    error(['Calibration file not found. Run calibrate_paper_targets(''quick'') ' ...
        'or calibrate_paper_targets(''full'') first.']);
end

allResults.constant=compare_controllers('constant',5,false);
for p=[5 10 15]
    key=sprintf('p%d',p);
    allResults.ftp.(key)=compare_controllers('ftp',p,false);
end

report=compare_with_paper_targets(allResults);
generate_paper_figures(allResults);
save(fullfile(out,'target_matched_reproduction.mat'), ...
    'allResults','report','-v7.3');
writetable(report.constant,fullfile(out,'TableII_target_comparison.csv'));
writetable(report.ftp,fullfile(out,'TableIII_target_comparison.csv'));
fprintf('Target-matched reproduction complete.\n');
end
