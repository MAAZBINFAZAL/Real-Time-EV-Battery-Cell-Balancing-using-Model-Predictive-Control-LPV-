function figures = generate_paper_figures(allResults)
%GENERATE_PAPER_FIGURES Generate paper-style Figures 5-11.

root=fileparts(fileparts(mfilename('fullpath')));
out=fullfile(root,'results','generated','paper_figures');
if ~isfolder(out), mkdir(out); end
figures=gobjects(0);

% Figures 5-7: constant-current cases.
constantNames={'tracking','maxmin','spread'};
figureNumbers=[5 6 7];
for q=1:3
    r=find_result(allResults.constant.results,constantNames{q});
    fig=plot_three_panel(r,sprintf('Figure %d reproduction: %s', ...
        figureNumbers(q),constantNames{q}));
    exportgraphics(fig,fullfile(out,sprintf('Fig%d_%s.png', ...
        figureNumbers(q),constantNames{q})),'Resolution',300);
    figures(end+1)=fig; %#ok<AGROW>
end

% Figure 8: constant minimum voltage and effort.
fig=figure('Name','Figure 8 reproduction','Color','w');
tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile; hold on;
for q=2:4
    r=allResults.constant.results{q};
    plot(r.time_s,min(r.voltage,[],1),'LineWidth',1.25);
end
ylabel('min(v^n) [V]'); grid on; legend({'J_t','J_m','J_\Delta'},'Location','best');
nexttile; hold on;
for q=2:4
    r=allResults.constant.results{q};
    plot(r.time_s,sum(r.balancingCurrent.^2,1),'LineWidth',1.25);
end
ylabel('e_k [A^2]'); xlabel('Time [s]'); grid on;
exportgraphics(fig,fullfile(out,'Fig8_constant_comparison.png'),'Resolution',300);
figures(end+1)=fig;

% Figure 9: one base FTP speed/power profile.
cfg=paper_parameters('ftp','none',5);
profile=ftp_cycle(cfg);
baseLength=min(2400,numel(profile.time_s));
fig=figure('Name','Figure 9 reproduction','Color','w');
tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile; plot(profile.time_s(1:baseLength),profile.speed_mps(1:baseLength),'LineWidth',1);
ylabel('Speed [m/s]'); grid on;
nexttile; plot(profile.time_s(1:baseLength),profile.power_W(1:baseLength)/1000,'LineWidth',1);
ylabel('Power [kW]'); xlabel('Time [s]'); grid on;
exportgraphics(fig,fullfile(out,'Fig9_FTP_speed_power.png'),'Resolution',300);
figures(end+1)=fig;

% Figure 10: FTP cell voltages for p=5.
ftp5=allResults.ftp.p5;
fig=figure('Name','Figure 10 reproduction','Color','w');
tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
for q=1:3
    r=find_result(ftp5.results,constantNames{q});
    nexttile; plot(r.time_s,r.voltage','LineWidth',0.65); grid on;
    ylabel('Voltage [V]'); title(sprintf('%s, p=5',constantNames{q}));
end
xlabel('Time [s]');
exportgraphics(fig,fullfile(out,'Fig10_FTP_voltages.png'),'Resolution',300);
figures(end+1)=fig;

% Figure 11: final-window minimum voltage and effort.
fig=figure('Name','Figure 11 reproduction','Color','w');
tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile; hold on;
for q=1:3
    r=find_result(ftp5.results,constantNames{q});
    window=max(1,numel(r.time_s)-300):numel(r.time_s);
    plot(r.time_s(window),min(r.voltage(:,window),[],1),'LineWidth',1.25);
end
ylabel('min(v^n) [V]'); grid on; legend({'J_t','J_m','J_\Delta'},'Location','best');
nexttile; hold on;
for q=1:3
    r=find_result(ftp5.results,constantNames{q});
    window=max(1,numel(r.time_s)-300):numel(r.time_s);
    plot(r.time_s(window),sum(r.balancingCurrent(:,window).^2,1),'LineWidth',1.25);
end
ylabel('e_k [A^2]'); xlabel('Time [s]'); grid on;
exportgraphics(fig,fullfile(out,'Fig11_FTP_final_window.png'),'Resolution',300);
figures(end+1)=fig;

fprintf('Paper-style figures saved in:\n%s\n',out);
end

function r=find_result(results,controller)
r=[];
for k=1:numel(results)
    if strcmpi(char(results{k}.cfg.controller),controller)
        r=results{k};
        return;
    end
end
error('Controller result not found: %s',controller);
end

function fig=plot_three_panel(r,name)
fig=figure('Name',name,'Color','w');
tiledlayout(3,1,'TileSpacing','compact','Padding','compact');
nexttile; plot(r.time_s,r.voltage','LineWidth',1); grid on;
ylabel('Voltage [V]'); yline(r.cfg.vmin,'--');
nexttile; plot(r.time_s,r.SOC','LineWidth',1); grid on; ylabel('SOC [-]');
nexttile; plot(r.time_s,r.balancingCurrent','LineWidth',1); grid on;
ylabel('u^n [A]'); xlabel('Time [s]');
legend(compose('Cell %d',1:r.cfg.N),'Location','bestoutside');
end
