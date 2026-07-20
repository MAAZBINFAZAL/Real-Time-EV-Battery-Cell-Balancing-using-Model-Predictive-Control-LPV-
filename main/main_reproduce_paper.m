function allResults=main_reproduce_paper()
%MAIN_REPRODUCE_PAPER Run steady-state and FTP comparison matrices.
% Saved calibration is applied automatically when paper_calibration.mat exists.
init_project;
root=fileparts(fileparts(mfilename('fullpath')));
allResults.constant=compare_controllers('constant',5,true);
for p=[5 10 15]
    allResults.ftp.(sprintf('p%d',p))=compare_controllers('ftp',p,false);
end
out=fullfile(root,'results','generated'); if ~isfolder(out), mkdir(out); end
save(fullfile(out,'paper_reproduction_all.mat'),'allResults','-v7.3');
export_comparison(allResults.constant,fullfile(out,'TableII_reproduction.csv'));
for p=[5 10 15]
    export_comparison(allResults.ftp.(sprintf('p%d',p)), ...
        fullfile(out,sprintf('TableIII_p%d_reproduction.csv',p)));
end
end
