% START_HERE Initialize the complete paper-reproduction project.
root = fileparts(mfilename('fullpath'));
addpath(genpath(root));
if ~isfolder(fullfile(root,'results','generated'))
    mkdir(fullfile(root,'results','generated'));
end
fprintf('Project ready: %s\n',root);
fprintf('Required sequence:\n');
fprintf('1) run_all_tests\n');
fprintf('2) calibrate_paper_targets(''full'')\n');
fprintf('3) main_reproduce_all_figures_tables\n');
fprintf('The final command generates all 11 figures and all 4 tables.\n');
