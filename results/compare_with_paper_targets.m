function report = compare_with_paper_targets(allResults)
%COMPARE_WITH_PAPER_TARGETS Create numerical error tables against the paper.

targets=paper_targets();

constant=allResults.constant.table;
constant.PaperOperationTime_s=targets.constant.operationTime_s(:);
constant.OperationTimeError_s=constant.OperationTime_s-constant.PaperOperationTime_s;
constant.PaperExtension_pct=targets.constant.extension_pct(:);
constant.ExtensionError_pct=constant.Extension_pct-constant.PaperExtension_pct;
report.constant=constant;

controllers=string(targets.ftp.controllers(:));
rows=table();
for hIndex=1:numel(targets.ftp.horizons)
    p=targets.ftp.horizons(hIndex);
    key=sprintf('p%d',p);
    tableNow=allResults.ftp.(key).table;
    tableNow=tableNow(tableNow.Controller~="none",:);
    targetDistance=targets.ftp.distance_m(hIndex,:).';
    targetExtension=targets.ftp.extension_pct(hIndex,:).';
    targetEffort=targets.ftp.meanEffort_A2(hIndex,:).';
    block=table(repmat(p,3,1),controllers,tableNow.Distance_m,targetDistance, ...
        tableNow.Distance_m-targetDistance,tableNow.Extension_pct,targetExtension, ...
        tableNow.Extension_pct-targetExtension,tableNow.MeanEffort_A2,targetEffort, ...
        tableNow.MeanEffort_A2-targetEffort, ...
        'VariableNames',{'Horizon','Controller','Distance_m','PaperDistance_m', ...
        'DistanceError_m','Extension_pct','PaperExtension_pct', ...
        'ExtensionError_pct','MeanEffort_A2','PaperMeanEffort_A2', ...
        'EffortError_A2'});
    if isempty(rows)
        rows=block;
    else
        rows=[rows;block]; %#ok<AGROW>
    end
end
report.ftp=rows;

disp('CONSTANT-CURRENT COMPARISON');
disp(report.constant);
disp('FTP COMPARISON');
disp(report.ftp);
end
