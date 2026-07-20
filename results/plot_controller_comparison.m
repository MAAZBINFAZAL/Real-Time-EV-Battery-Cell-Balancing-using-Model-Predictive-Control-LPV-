function fig = plot_controller_comparison(comparison)
%PLOT_CONTROLLER_COMPARISON Compare minimum voltage and balancing effort.
fig=figure('Name','Controller comparison');
tiledlayout(2,1,'TileSpacing','compact');
nexttile; hold on;
for q=1:numel(comparison.results)
    r=comparison.results{q}; plot(r.time_s,min(r.voltage,[],1),'LineWidth',1.2);
end
ylabel('Minimum voltage [V]'); grid on; legend(comparison.table.Controller,'Location','best');
nexttile; hold on;
for q=1:numel(comparison.results)
    r=comparison.results{q}; plot(r.time_s,sum(r.balancingCurrent.^2,1),'LineWidth',1.2);
end
ylabel('e_k [A^2]'); xlabel('Time [s]'); grid on;
end
