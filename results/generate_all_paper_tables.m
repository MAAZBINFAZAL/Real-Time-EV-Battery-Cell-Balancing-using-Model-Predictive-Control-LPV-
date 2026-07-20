function tables = generate_all_paper_tables(allResults, benchmarkT)
%GENERATE_ALL_PAPER_TABLES Regenerate Tables I-IV from model/results.
%
% Table I is read from the implemented cell-variation structure.
% Tables II-III are computed from closed-loop simulations.
% Table IV is measured by the QP benchmark on the current MATLAB machine.
% Published target values are exported separately for error auditing and are
% never substituted into the reproduction tables.

root = fileparts(fileparts(mfilename('fullpath')));
out = fullfile(root,'results','generated','paper_tables');
if ~isfolder(out), mkdir(out); end

%% Table I - ECM parameter variation
v = cell_variation_table();
tables.TableI = table(v.C,v.Ro,v.Rp,v.Cp, ...
    'VariableNames',{'C_ratio','Ro_ratio','Rp_ratio','Cp_ratio'}, ...
    'RowNames',cellstr(compose('Cell_%d',1:5)));
writetable(tables.TableI,fullfile(out,'TableI_ECM_parameter_variation.csv'), ...
    'WriteRowNames',true);
export_table_figure(tables.TableI,'TABLE I - VARIATION OF ECM PARAMETERS', ...
    fullfile(out,'TableI_ECM_parameter_variation.png'));

%% Table II - constant-current simulation results
controllers = {'none','tracking','maxmin','spread'};
setupLabels = {'No balancing','J_t','J_m','J_Delta'};
operation = zeros(4,1);
for q = 1:4
    r = find_controller_result(allResults.constant.results,controllers{q});
    operation(q) = r.operationTime_s;
end
extension = 100*(operation-operation(1))/operation(1);
tables.TableII = table(string(setupLabels(:)),operation,extension, ...
    'VariableNames',{'Setup','OperationTime_s','Extension_pct'});
tables.TableII.Extension_pct(1) = NaN;
writetable(tables.TableII,fullfile(out,'TableII_constant_current_results.csv'));
export_table_figure(tables.TableII, ...
    'TABLE II - SIMULATION RESULTS FOR CONSTANT DISCHARGE CURRENT', ...
    fullfile(out,'TableII_constant_current_results.png'));

%% Table III - FTP results for p=5,10,15
horizons = [5 10 15];
controllers3 = {'tracking','maxmin','spread'};
setup3 = {'J_t','J_m','J_Delta'};
rows = cell(1+numel(horizons)*3,5);
base = find_controller_result(allResults.ftp.p5.results,'none');
rows(1,:) = {'No balancing',NaN,base.finalDistance_m,NaN,0};
row = 2;
for h = 1:numel(horizons)
    key = sprintf('p%d',horizons(h));
    group = allResults.ftp.(key);
    baseH = find_controller_result(group.results,'none');
    for q = 1:3
        r = find_controller_result(group.results,controllers3{q});
        extension = 100*(r.finalDistance_m-baseH.finalDistance_m) / ...
            max(baseH.finalDistance_m,eps);
        rows(row,:) = {setup3{q},horizons(h),r.finalDistance_m, ...
            extension,r.metrics.meanBalancingEffort_A2};
        row = row + 1;
    end
end
tables.TableIII = table(string(rows(:,1)),cell2mat_numeric(rows(:,2)), ...
    cell2mat_numeric(rows(:,3)),cell2mat_numeric(rows(:,4)), ...
    cell2mat_numeric(rows(:,5)), ...
    'VariableNames',{'Setup','p','Distance_m','Extension_pct','MeanEffort_A2'});
writetable(tables.TableIII,fullfile(out,'TableIII_FTP_cycle_results.csv'));
export_table_figure(tables.TableIII,'TABLE III - SIMULATION RESULTS FOR FTP CYCLE', ...
    fullfile(out,'TableIII_FTP_cycle_results.png'));

%% Table IV - measured computation time
if nargin < 2 || isempty(benchmarkT)
    benchmarkT = benchmark_mpc(20);
end
tables.TableIV = benchmarkT;
writetable(tables.TableIV,fullfile(out,'TableIV_computational_time_ms.csv'), ...
    'WriteRowNames',true);
export_table_figure(tables.TableIV, ...
    'TABLE IV - COMPARISON OF COMPUTATIONAL TIME [ms]', ...
    fullfile(out,'TableIV_computational_time_ms.png'));

%% Independent target-comparison audit
comparison = compare_with_paper_targets(allResults);
tables.TableIIComparison = comparison.constant;
tables.TableIIIComparison = comparison.ftp;
writetable(comparison.constant,fullfile(out,'Audit_TableII_vs_paper.csv'));
writetable(comparison.ftp,fullfile(out,'Audit_TableIII_vs_paper.csv'));

save(fullfile(out,'all_paper_tables.mat'),'tables','-v7.3');
fprintf('Generated all four paper tables in:\n%s\n',out);
end

function out = cell2mat_numeric(column)
%CELL2MAT_NUMERIC Convert a mixed table column to a numeric vector.
if isnumeric(column)
    out = column;
    return;
end
out = nan(numel(column),1);
for k = 1:numel(column)
    value = column{k};
    if isempty(value)
        out(k) = NaN;
    else
        out(k) = double(value);
    end
end
end
