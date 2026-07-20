function write_result_series_csv(r, outputFile)
%WRITE_RESULT_SERIES_CSV Export every plotted result signal to CSV.

N = r.cfg.N;
T = table(r.time_s(:),r.packCurrent(:),r.distance_m(:), ...
    'VariableNames',{'Time_s','PackCurrent_A','Distance_m'});
for n = 1:N
    T.(sprintf('Cell%d_Voltage_V',n)) = r.voltage(n,:).';
    T.(sprintf('Cell%d_SOC',n)) = r.SOC(n,:).';
    T.(sprintf('Cell%d_Vp_V',n)) = r.Vp(n,:).';
    T.(sprintf('Cell%d_BalancingCurrent_A',n)) = ...
        r.balancingCurrent(n,:).';
end
T.BalancingEffort_A2 = sum(r.balancingCurrent.^2,1).';
T.MinCellVoltage_V = min(r.voltage,[],1).';
T.SolveTime_ms = 1000*r.solveTime_s(:);
writetable(T,outputFile);
end
