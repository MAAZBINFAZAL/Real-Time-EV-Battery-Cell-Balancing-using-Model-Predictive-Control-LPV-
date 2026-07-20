function paths = save_artifact_figure(fig, outputFolder, baseName, data)
%SAVE_ARTIFACT_FIGURE Save PNG, editable FIG, vector PDF, and source MAT.

if ~isfolder(outputFolder), mkdir(outputFolder); end
paths.png = fullfile(outputFolder,[baseName '.png']);
paths.fig = fullfile(outputFolder,[baseName '.fig']);
paths.pdf = fullfile(outputFolder,[baseName '.pdf']);
paths.mat = fullfile(outputFolder,[baseName '_data.mat']);

exportgraphics(fig,paths.png,'Resolution',300);
exportgraphics(fig,paths.pdf,'ContentType','vector');
savefig(fig,paths.fig);
if nargin >= 4
    save(paths.mat,'data','-v7.3');
end
end
