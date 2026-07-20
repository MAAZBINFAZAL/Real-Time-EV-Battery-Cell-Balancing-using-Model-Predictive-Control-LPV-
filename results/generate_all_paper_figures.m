function inventory = generate_all_paper_figures(allResults)
%GENERATE_ALL_PAPER_FIGURES Regenerate Figures 1-11 from code and results.
%
% Figures 1-2 are programmatic model schematics.
% Figures 3-4 are generated from the implemented ECM/OCV definitions.
% Figures 5-11 are generated only from closed-loop simulation outputs.
% Every figure is saved as PNG, PDF, FIG, and a MAT source-data file.

root = fileparts(fileparts(mfilename('fullpath')));
out = fullfile(root,'results','generated','paper_figures');
dataOut = fullfile(root,'results','generated','paper_data');
if ~isfolder(out), mkdir(out); end
if ~isfolder(dataOut), mkdir(dataOut); end

rows = {};

%% Figure 1 - battery pack and balancing converter schematic
fig = figure('Color','w','Visible','off','Position',[100 100 1000 500]);
ax = axes(fig,'Position',[0.03 0.04 0.94 0.92]);
axis(ax,[0 10 0 6]); axis(ax,'off'); hold(ax,'on');
rectangle(ax,'Position',[1 5 8 0.65],'Curvature',0.05,'LineWidth',1.5);
text(ax,5,5.32,'Power Converter','HorizontalAlignment','center','FontSize',14);
cellX = [1.5 3.3 6.7 8.5];
cellLabels = {'1^{st} cell','2^{nd} cell','(N-1)^{th} cell','N^{th} cell'};
for n = 1:numel(cellX)
    rectangle(ax,'Position',[cellX(n)-0.45 3.25 0.9 0.55], ...
        'LineWidth',1.5);
    text(ax,cellX(n),3.525,sprintf('Cell %d',n),'HorizontalAlignment','center');
    quiver(ax,cellX(n),3.85,0,0.95,0,'LineWidth',1.2,'MaxHeadSize',0.25);
    text(ax,cellX(n)+0.12,4.25,sprintf('$u^{%d}$',n), ...
        'Interpreter','latex','FontSize',12);
    text(ax,cellX(n),3.05,cellLabels{n},'HorizontalAlignment','center', ...
        'Interpreter','tex');
end
plot(ax,[0.8 9.2],[3.525 3.525],'k-','LineWidth',1.5);
plot(ax,[0.8 0.8 4.05],[3.525 1.35 1.35],'k-','LineWidth',1.5);
plot(ax,[5.95 9.2 9.2],[1.35 1.35 3.525],'k-','LineWidth',1.5);
rectangle(ax,'Position',[4.05 0.75 1.9 1.2],'Curvature',0.2,'LineWidth',1.5);
text(ax,5,1.35,'EV Load','HorizontalAlignment','center','FontSize',13);
quiver(ax,6.7,1.35,-0.6,0,0,'LineWidth',1.2,'MaxHeadSize',0.3);
text(ax,6.55,1.58,'$i$','Interpreter','latex','FontSize',13);
plot(ax,[4.35 5.65],[4.15 4.15],'k--','LineWidth',1.0);
title(ax,'Structure of Series-Connected Battery Cells With Balancing Current');
data = struct('source','Programmatic schematic of the implemented topology', ...
    'N',allResults.constant.results{1}.cfg.N);
save_artifact_figure(fig,out,'Fig1_pack_structure',data); close(fig);
rows(end+1,:) = {1,'Pack structure schematic','Model schematic','Fig1_pack_structure_data.mat'}; %#ok<AGROW>

%% Figure 2 - equivalent circuit model schematic
fig = figure('Color','w','Visible','off','Position',[100 100 900 480]);
ax = axes(fig,'Position',[0.04 0.05 0.92 0.90]);
axis(ax,[0 12 0 7]); axis(ax,'off'); hold(ax,'on');
% Main loop and OCV source.
plot(ax,[1.5 1.5],[1.5 5.2],'k-','LineWidth',1.5);
plot(ax,[1.0 2.0],[3.0 3.0],'k-','LineWidth',2.0);
plot(ax,[1.2 1.8],[3.45 3.45],'k-','LineWidth',1.2);
text(ax,0.45,3.25,'$V_{oc}^{n}$','Interpreter','latex','FontSize',15);
plot(ax,[1.5 3.0],[5.2 5.2],'k-','LineWidth',1.5);
draw_resistor(ax,3.0,4.6,5.2,0.20);
text(ax,3.8,5.65,'$R_o^{n}$','Interpreter','latex','FontSize',14,'HorizontalAlignment','center');
plot(ax,[4.6 6.0],[5.2 5.2],'k-','LineWidth',1.5);
draw_resistor(ax,6.0,7.7,5.2,0.20);
text(ax,6.85,5.65,'$R_p^{n}$','Interpreter','latex','FontSize',14,'HorizontalAlignment','center');
plot(ax,[7.7 10.4],[5.2 5.2],'k-','LineWidth',1.5);
% Capacitor branch across R_p.
plot(ax,[6.0 6.0],[5.2 6.2],'k-','LineWidth',1.2);
plot(ax,[7.7 7.7],[5.2 6.2],'k-','LineWidth',1.2);
plot(ax,[6.0 6.65],[6.2 6.2],'k-','LineWidth',1.2);
plot(ax,[7.05 7.7],[6.2 6.2],'k-','LineWidth',1.2);
plot(ax,[6.65 6.65],[5.85 6.55],'k-','LineWidth',1.5);
plot(ax,[7.05 7.05],[5.85 6.55],'k-','LineWidth',1.5);
text(ax,6.85,6.65,'$C_p^{n}$','Interpreter','latex','FontSize',14,'HorizontalAlignment','center');
text(ax,6.85,6.95,'$V_p^{n}$','Interpreter','latex','FontSize',14,'HorizontalAlignment','center');
% Output and return.
plot(ax,[10.4 10.4 1.5],[5.2 1.5 1.5],'k-','LineWidth',1.5);
plot(ax,10.4,5.2,'ko','MarkerFaceColor','w','MarkerSize',7);
plot(ax,10.4,1.5,'ko','MarkerFaceColor','w','MarkerSize',7);
text(ax,10.75,5.25,'+','FontSize',15);
text(ax,10.75,1.35,'-','FontSize',15);
text(ax,11.15,3.35,'$v^{n}$','Interpreter','latex','FontSize',15);
quiver(ax,5.2,1.5,-1.3,0,0,'LineWidth',1.2,'MaxHeadSize',0.25);
text(ax,4.55,1.85,'$i^{n}$','Interpreter','latex','FontSize',14);
title(ax,'Equivalent Circuit Model of One Battery Cell');
data = struct('source','Programmatic schematic of equations (3a)-(3c)');
save_artifact_figure(fig,out,'Fig2_equivalent_circuit',data); close(fig);
rows(end+1,:) = {2,'Equivalent circuit model','Model schematic','Fig2_equivalent_circuit_data.mat'}; %#ok<AGROW>

%% Figure 3 - nominal ECM parameter dependencies
nominal = cell_parameters_nominal();
s = nominal.socGrid;
Ro = nominal.RoGrid_Ohm;
Rp = nominal.RpGrid_Ohm;
tau = nominal.RpGrid_Ohm .* nominal.CpGrid_F;
fig = figure('Color','w','Visible','off','Position',[100 100 850 800]);
tl = tiledlayout(fig,3,1,'TileSpacing','compact','Padding','compact');
ax1 = nexttile(tl); plot(ax1,s(2:10),Ro(2:10),'-o','LineWidth',1.5); grid(ax1,'on');
ylabel(ax1,'R_o [\Omega]'); xlabel(ax1,'State of Charge'); xlim(ax1,[0.1 0.9]);
ax2 = nexttile(tl); plot(ax2,s(2:11),Rp(2:11),'-o','LineWidth',1.5); grid(ax2,'on');
ylabel(ax2,'R_p [\Omega]'); xlabel(ax2,'State of Charge'); xlim(ax2,[0.1 1]);
ax3 = nexttile(tl); plot(ax3,s(2:11),tau(2:11),'-o','LineWidth',1.5); grid(ax3,'on');
ylabel(ax3,'C_p R_p [s]'); xlabel(ax3,'State of Charge'); xlim(ax3,[0.1 1]);
title(tl,'Parameters for a Nominal Cell');
data = struct('SOC',s,'Ro_Ohm',Ro,'Rp_Ohm',Rp,'Tau_s',tau, ...
    'Cp_F',nominal.CpGrid_F,'source','Digitized model definition from Fig. 3');
save_artifact_figure(fig,out,'Fig3_nominal_parameters',data); close(fig);
T3 = table(s,Ro,Rp,tau,nominal.CpGrid_F, ...
    'VariableNames',{'SOC','Ro_Ohm','Rp_Ohm','RpCp_s','Cp_F'});
writetable(T3,fullfile(dataOut,'Fig3_nominal_parameters.csv'));
rows(end+1,:) = {3,'Nominal ECM parameters','Implemented parameter model','Fig3_nominal_parameters_data.mat'}; %#ok<AGROW>

%% Figure 4 - OCV-SOC relation
sDense = linspace(0,1,1001).';
Voc = voc_from_soc(sDense);
fig = figure('Color','w','Visible','off','Position',[100 100 700 520]);
plot(sDense,Voc,'LineWidth',1.7); grid on;
xlabel('SOC'); ylabel('VOC'); xlim([0 1]); ylim([2.4 4.4]);
title('Open Circuit Voltage Versus State of Charge');
data = struct('SOC',sDense,'VOC_V',Voc, ...
    'equation','VOC=-1.9123*SOC^2+3.6775*SOC+2.4348');
save_artifact_figure(fig,out,'Fig4_ocv_soc',data); close(fig);
writetable(table(sDense,Voc,'VariableNames',{'SOC','VOC_V'}), ...
    fullfile(dataOut,'Fig4_ocv_soc.csv'));
rows(end+1,:) = {4,'OCV versus SOC','Exact implemented polynomial','Fig4_ocv_soc_data.mat'}; %#ok<AGROW>

%% Figures 5-7 - constant-current closed-loop results
controllers = {'tracking','maxmin','spread'};
labels = {'J_t','J_m','J_\Delta'};
for q = 1:3
    r = find_controller_result(allResults.constant.results,controllers{q});
    fig = plot_constant_case(r,labels{q});
    baseName = sprintf('Fig%d_constant_%s',q+4,controllers{q});
    data = struct('result',r,'source','Closed-loop nonlinear-plant simulation');
    save_artifact_figure(fig,out,baseName,data); close(fig);
    write_result_series_csv(r,fullfile(dataOut,[baseName '.csv']));
    rows(end+1,:) = {q+4,sprintf('Constant-current %s',labels{q}), ...
        'Closed-loop simulation',[baseName '_data.mat']}; %#ok<AGROW>
end

%% Figure 8 - steady-state minimum voltage and effort comparison
rTrack = find_controller_result(allResults.constant.results,'tracking');
rMax = find_controller_result(allResults.constant.results,'maxmin');
rSpread = find_controller_result(allResults.constant.results,'spread');
constantSet = {rTrack,rMax,rSpread};
fig = figure('Color','w','Visible','off','Position',[100 100 900 700]);
axA = axes(fig,'Position',[0.10 0.56 0.84 0.36]); hold(axA,'on'); grid(axA,'on');
axB = axes(fig,'Position',[0.10 0.10 0.84 0.36]); hold(axB,'on'); grid(axB,'on');
for q = 1:3
    r = constantSet{q};
    plot(axA,r.time_s,min(r.voltage,[],1),'LineWidth',1.4);
    plot(axB,r.time_s,sum(r.balancingCurrent.^2,1),'LineWidth',1.4);
end
ylabel(axA,'min(v^n) [V]'); title(axA,'(a) Minimum cell voltage');
ylabel(axB,'e_k [A^2]'); xlabel(axB,'Time [s]'); title(axB,'(b) Balancing efforts');
legend(axA,{'J_t','J_m','J_\Delta'},'Location','best','Interpreter','tex');
legend(axB,{'J_t','J_m','J_\Delta'},'Location','best','Interpreter','tex');
xMax = max(cellfun(@(r) r.time_s(end),constantSet));
xlim(axA,[0 xMax]); xlim(axB,[0 xMax]); ylim(axA,[2.5 4.05]);
% Final-window inset from actual simulation data.
inset = axes(fig,'Position',[0.18 0.66 0.30 0.14]); hold(inset,'on'); box(inset,'on'); grid(inset,'on');
for q = 1:3
    r = constantSet{q};
    ids = max(1,numel(r.time_s)-130):numel(r.time_s);
    plot(inset,r.time_s(ids),min(r.voltage(:,ids),[],1),'LineWidth',1.0);
end
set(inset,'FontSize',8);
data = struct('tracking',rTrack,'maxmin',rMax,'spread',rSpread, ...
    'source','Closed-loop constant-current simulations');
save_artifact_figure(fig,out,'Fig8_constant_comparison',data); close(fig);
rows(end+1,:) = {8,'Constant minimum voltage and effort comparison', ...
    'Closed-loop simulation','Fig8_constant_comparison_data.mat'}; %#ok<AGROW>

%% Figure 9 - FTP speed and reconstructed requested power
cfg9 = paper_parameters('ftp','none',5);
profile = ftp_cycle(cfg9);
baseN = numel(profile.baseTime_s);
fig = figure('Color','w','Visible','off','Position',[100 100 900 650]);
tl = tiledlayout(fig,2,1,'TileSpacing','compact','Padding','compact');
ax1 = nexttile(tl); plot(ax1,profile.baseTime_s,profile.baseSpeed_mps,'LineWidth',1.1); grid(ax1,'on');
ylabel(ax1,'Speed [m/s]'); xlabel(ax1,'Time [s]'); title(ax1,'(a) Vehicle Speed');
ax2 = nexttile(tl); plot(ax2,profile.baseTime_s,profile.basePower_W/1000,'LineWidth',1.0); grid(ax2,'on');
ylabel(ax2,'Power [kW]'); xlabel(ax2,'Time [s]'); title(ax2,'(b) Request Power');
xlim(ax1,[0 profile.baseTime_s(end)]); xlim(ax2,[0 profile.baseTime_s(end)]);
data = struct('time_s',profile.baseTime_s,'speed_mps',profile.baseSpeed_mps, ...
    'power_W',profile.basePower_W,'source',profile.source,'numberOfSamples',baseN);
save_artifact_figure(fig,out,'Fig9_ftp_speed_power',data); close(fig);
writetable(table(profile.baseTime_s,profile.baseSpeed_mps,profile.basePower_W, ...
    'VariableNames',{'Time_s','Speed_mps','RequestedPower_W'}), ...
    fullfile(dataOut,'Fig9_ftp_speed_power.csv'));
rows(end+1,:) = {9,'FTP speed and requested power', ...
    'Published speed input plus reconstructed power','Fig9_ftp_speed_power_data.mat'}; %#ok<AGROW>

%% Figure 10 - dynamic cell voltages for p=5
ftp5 = allResults.ftp.p5;
ftpSet = {find_controller_result(ftp5.results,'tracking'), ...
    find_controller_result(ftp5.results,'maxmin'), ...
    find_controller_result(ftp5.results,'spread')};
fig = figure('Color','w','Visible','off','Position',[100 100 1000 900]);
axesPos = [0.09 0.69 0.85 0.25; 0.09 0.39 0.85 0.25; 0.09 0.09 0.85 0.25];
for q = 1:3
    r = ftpSet{q};
    ax = axes(fig,'Position',axesPos(q,:));
    plot(ax,r.time_s,r.voltage','LineWidth',0.60); grid(ax,'on');
    ylabel(ax,'Voltage v^n [V]'); xlabel(ax,'Time [s]');
    title(ax,sprintf('Voltage for %s',labels{q}),'Interpreter','tex');
    ylim(ax,[2.5 4.5]);
    if q == 1
        legend(ax,compose('Cell_%d',1:r.cfg.N),'Location','northeast','Interpreter','tex');
    end
    % Final-window inset generated from the same result.
    insetY = axesPos(q,2)+0.055;
    inset = axes(fig,'Position',[0.18 insetY 0.30 0.105]);
    ids = max(1,numel(r.time_s)-60):numel(r.time_s);
    plot(inset,r.time_s(ids),r.voltage(:,ids)','LineWidth',0.65); box(inset,'on'); grid(inset,'on');
    set(inset,'FontSize',7);
end
data = struct('tracking',ftpSet{1},'maxmin',ftpSet{2},'spread',ftpSet{3}, ...
    'source','Closed-loop FTP simulations, p=5');
save_artifact_figure(fig,out,'Fig10_ftp_cell_voltages',data); close(fig);
for q = 1:3
    write_result_series_csv(ftpSet{q},fullfile(dataOut, ...
        sprintf('Fig10_%s_p5.csv',controllers{q})));
end
rows(end+1,:) = {10,'FTP cell-voltage comparison','Closed-loop simulation', ...
    'Fig10_ftp_cell_voltages_data.mat'}; %#ok<AGROW>

%% Figure 11 - final dynamic minimum voltage and effort
fig = figure('Color','w','Visible','off','Position',[100 100 900 700]);
axA = axes(fig,'Position',[0.10 0.56 0.84 0.36]); hold(axA,'on'); grid(axA,'on');
axB = axes(fig,'Position',[0.10 0.10 0.84 0.36]); hold(axB,'on'); grid(axB,'on');
for q = 1:3
    r = ftpSet{q};
    ids = max(1,numel(r.time_s)-300):numel(r.time_s);
    plot(axA,r.time_s(ids),min(r.voltage(:,ids),[],1),'LineWidth',1.35);
    plot(axB,r.time_s(ids),sum(r.balancingCurrent(:,ids).^2,1),'LineWidth',1.35);
end
ylabel(axA,'min(v^n) [V]'); title(axA,'(a) Minimum cell voltage');
ylabel(axB,'e_k [A^2]'); xlabel(axB,'Time [s]'); title(axB,'(b) Balancing efforts');
legend(axA,{'J_t','J_m','J_\Delta'},'Location','best','Interpreter','tex');
legend(axB,{'J_t','J_m','J_\Delta'},'Location','best','Interpreter','tex');
data = struct('tracking',ftpSet{1},'maxmin',ftpSet{2},'spread',ftpSet{3}, ...
    'windowLength_s',300,'source','Final 300 s of closed-loop FTP simulations');
save_artifact_figure(fig,out,'Fig11_ftp_final_comparison',data); close(fig);
rows(end+1,:) = {11,'FTP final minimum voltage and effort', ...
    'Closed-loop simulation','Fig11_ftp_final_comparison_data.mat'}; %#ok<AGROW>

inventory = table(cell2mat(rows(:,1)),string(rows(:,2)),string(rows(:,3)), ...
    string(rows(:,4)),'VariableNames', ...
    {'Figure','Description','SourceType','SourceDataFile'});
writetable(inventory,fullfile(root,'results','generated','FigureInventory.csv'));
fprintf('Generated all 11 paper figures in:\n%s\n',out);
end

function fig = plot_constant_case(r,controllerLabel)
fig = figure('Color','w','Visible','off','Position',[100 100 950 900]);
ax1 = axes(fig,'Position',[0.10 0.69 0.82 0.25]);
plot(ax1,r.time_s,r.voltage','LineWidth',1.0); grid(ax1,'on');
ylabel(ax1,'Voltage v^n [V]'); xlabel(ax1,'Time [s]'); title(ax1,'(a) Voltage');
ylim(ax1,[2.5 4.1]);
ax2 = axes(fig,'Position',[0.10 0.39 0.82 0.25]);
plot(ax2,r.time_s,r.SOC','LineWidth',1.0); grid(ax2,'on');
ylabel(ax2,'SOC s^n [-]'); xlabel(ax2,'Time [s]'); title(ax2,'(b) SOC'); ylim(ax2,[0 1]);
ax3 = axes(fig,'Position',[0.10 0.09 0.82 0.25]);
plot(ax3,r.time_s,r.balancingCurrent','LineWidth',1.0); grid(ax3,'on');
ylabel(ax3,'Currents u^n [A]'); xlabel(ax3,'Time [s]'); title(ax3,'(c) Balancing currents');
ylim(ax3,[r.cfg.umin r.cfg.umax]);
legend(ax1,compose('Cell_%d',1:r.cfg.N),'Location','northeast','Interpreter','tex');
legend(ax2,compose('Cell_%d',1:r.cfg.N),'Location','northeast','Interpreter','tex');
legend(ax3,compose('Cell_%d',1:r.cfg.N),'Location','northeast','Interpreter','tex');
% Insets are based only on the actual final simulation window.
ids = max(1,numel(r.time_s)-100):numel(r.time_s);
in1 = axes(fig,'Position',[0.18 0.74 0.28 0.11]);
plot(in1,r.time_s(ids),r.voltage(:,ids)','LineWidth',0.75); grid(in1,'on'); box(in1,'on'); set(in1,'FontSize',7);
in2 = axes(fig,'Position',[0.18 0.44 0.28 0.11]);
plot(in2,r.time_s(ids),r.SOC(:,ids)','LineWidth',0.75); grid(in2,'on'); box(in2,'on'); set(in2,'FontSize',7);
annotation(fig,'textbox',[0.2 0.955 0.6 0.035], ...
    'String',sprintf('Results for %s with constant discharge current',controllerLabel), ...
    'EdgeColor','none','HorizontalAlignment','center','FontWeight','bold', ...
    'Interpreter','tex');
end

function draw_resistor(ax,x1,x2,y,amplitude)
segments = 8;
x = linspace(x1,x2,2*segments+1);
yValues = y*ones(size(x));
for k = 2:numel(x)-1
    yValues(k) = y + amplitude*(-1)^k;
end
plot(ax,x,yValues,'k-','LineWidth',1.5);
end
