function filename=export_comparison(comparison,filename)
%EXPORT_COMPARISON Save comparison table to CSV.
if nargin<2
    filename=fullfile(pwd,'results','generated','comparison.csv');
end
folder=fileparts(filename); if ~isfolder(folder), mkdir(folder); end
writetable(comparison.table,filename);
end
