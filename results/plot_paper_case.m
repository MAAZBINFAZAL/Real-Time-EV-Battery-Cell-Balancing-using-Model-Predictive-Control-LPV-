function fig = plot_paper_case(result)
%PLOT_PAPER_CASE Voltage, SOC, and balancing-current panels.
t=result.time_s;
fig=figure('Name',sprintf('%s-%s-p%d',result.cfg.scenario,result.cfg.controller,result.cfg.p));
tiledlayout(3,1,'TileSpacing','compact');
nexttile; plot(t,result.voltage','LineWidth',1); yline(result.cfg.vmin,'--');
ylabel('Voltage [V]'); title(sprintf('%s, %s, p=%d',result.cfg.scenario,result.cfg.controller,result.cfg.p)); grid on;
nexttile; plot(t,result.SOC','LineWidth',1); ylabel('SOC [-]'); grid on;
nexttile; plot(t,result.balancingCurrent','LineWidth',1); ylabel('u [A]'); xlabel('Time [s]'); grid on;
legend(compose('Cell %d',1:result.cfg.N),'Location','bestoutside');
end
