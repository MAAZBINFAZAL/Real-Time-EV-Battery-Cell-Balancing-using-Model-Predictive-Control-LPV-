function comparison = compare_controllers(scenario,horizon,makePlots)
%COMPARE_CONTROLLERS Run no balancing and all three MPC strategies.
if nargin<1, scenario='constant'; end
if nargin<2, horizon=5; end
if nargin<3, makePlots=true; end
controllers={'none','tracking','maxmin','spread'};
resultsCell=cell(size(controllers));
for q=1:numel(controllers)
    cfg=paper_parameters(scenario,controllers{q},horizon);
    resultsCell{q}=run_case(cfg);
end
base=resultsCell{1};
labels=string(controllers(:));
time=zeros(4,1); distance=zeros(4,1); effort=zeros(4,1); solveMs=zeros(4,1);
for q=1:4
    time(q)=resultsCell{q}.operationTime_s;
    distance(q)=resultsCell{q}.finalDistance_m;
    effort(q)=resultsCell{q}.metrics.meanBalancingEffort_A2;
    solveMs(q)=resultsCell{q}.metrics.meanSolveTime_ms;
end
if strcmpi(scenario,'constant')
    extension=100*(time-time(1))/max(time(1),eps);
else
    extension=100*(distance-distance(1))/max(distance(1),eps);
end
comparison.results=resultsCell;
comparison.table=table(labels,repmat(horizon,4,1),time,distance,extension,effort,solveMs, ...
    'VariableNames',{'Controller','Horizon','OperationTime_s','Distance_m', ...
    'Extension_pct','MeanEffort_A2','MeanSolveTime_ms'});
disp(comparison.table);
if makePlots, plot_controller_comparison(comparison); end
end
