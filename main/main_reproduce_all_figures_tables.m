function output = main_reproduce_all_figures_tables(runBenchmark)
%MAIN_REPRODUCE_ALL_FIGURES_TABLES Generate all 11 figures and 4 tables.
%
% Run after:
%   START_HERE
%   run_all_tests
%   calibrate_paper_targets('full')
%
% Primary artifacts are generated from model definitions, closed-loop
% simulation output, and measured QP solver timing. Published table values
% are used only in separate error-audit files.

if nargin < 1, runBenchmark = true; end
init_project;
root = fileparts(fileparts(mfilename('fullpath')));
out = fullfile(root,'results','generated');
if ~isfolder(out), mkdir(out); end

calFile = fullfile(out,'paper_calibration.mat');
if ~isfile(calFile)
    error(['Calibration file not found. Run ' ...
        'calibrate_paper_targets(''full'') before this command.']);
end

fprintf('\nRunning Table II / Figures 5-8 constant-current cases...\n');
allResults.constant = compare_controllers('constant',5,false);

fprintf('\nRunning Table III / Figures 9-11 FTP cases...\n');
for p = [5 10 15]
    key = sprintf('p%d',p);
    allResults.ftp.(key) = compare_controllers('ftp',p,false);
end

if runBenchmark
    fprintf('\nRunning actual Table IV computation benchmark...\n');
    benchmarkT = benchmark_mpc(20);
else
    benchmarkT = table();
end

fprintf('\nGenerating all paper figures...\n');
figureInventory = generate_all_paper_figures(allResults);

fprintf('\nGenerating all paper tables...\n');
tables = generate_all_paper_tables(allResults,benchmarkT);

figureRows = table(repmat("Figure",height(figureInventory),1), ...
    string(figureInventory.Figure),string(figureInventory.Description), ...
    string(figureInventory.SourceType),string(figureInventory.SourceDataFile), ...
    'VariableNames',{'ArtifactType','Number','Description','SourceType','SourceDataFile'});

tableNumbers = string((1:4).');
tableDescriptions = ["ECM parameter variation"; ...
    "Constant-current simulation results"; ...
    "FTP-cycle simulation results"; ...
    "Measured QP computational time"];
tableSources = ["Implemented parameter structure"; ...
    "Closed-loop simulation"; ...
    "Closed-loop simulation"; ...
    "Measured solver benchmark"];
tableDataFiles = ["TableI_ECM_parameter_variation.csv"; ...
    "TableII_constant_current_results.csv"; ...
    "TableIII_FTP_cycle_results.csv"; ...
    "TableIV_computational_time_ms.csv"];
tableRows = table(repmat("Table",4,1),tableNumbers,tableDescriptions, ...
    tableSources,tableDataFiles, ...
    'VariableNames',figureRows.Properties.VariableNames);
artifactManifest = [figureRows;tableRows];
writetable(artifactManifest,fullfile(out,'ArtifactManifest.csv'));

output = struct('allResults',allResults,'benchmark',benchmarkT, ...
    'tables',tables,'figureInventory',figureInventory, ...
    'artifactManifest',artifactManifest);
save(fullfile(out,'complete_paper_reproduction.mat'),'output','-v7.3');

fid = fopen(fullfile(out,'REPRODUCTION_COMPLETE.txt'),'w');
fprintf(fid,'Generated: %s\n',datestr(now,31));
fprintf(fid,'Figures generated: 11\n');
fprintf(fid,'Tables generated: 4\n');
fprintf(fid,'All result figures use simulation arrays, not traced paper curves.\n');
fprintf(fid,'Figures 1-2 are programmatic schematics.\n');
fprintf(fid,'Figures 3-4 use the implemented ECM and OCV definitions.\n');
fprintf(fid,'Figures 5-11 use closed-loop simulation outputs.\n');
fprintf(fid,'Tables II-III use simulation metrics. Table IV uses measured timing.\n');
fclose(fid);

fprintf('\nCOMPLETE: 11 figures and 4 tables generated.\n');
fprintf('Output folder:\n%s\n',out);
end
