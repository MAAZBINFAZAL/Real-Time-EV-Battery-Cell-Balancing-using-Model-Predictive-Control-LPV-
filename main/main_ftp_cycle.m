function comparison=main_ftp_cycle(horizon)
%MAIN_FTP_CYCLE Reproduce the dynamic FTP cases for one horizon.
if nargin<1, horizon=5; end
init_project;
root=fileparts(fileparts(mfilename('fullpath')));
comparison=compare_controllers('ftp',horizon,true);
export_comparison(comparison,fullfile(root,'results','generated',sprintf('ftp_p%d.csv',horizon)));
save(fullfile(root,'results','generated',sprintf('ftp_p%d.mat',horizon)),'comparison','-v7.3');
end
