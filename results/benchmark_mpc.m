function T = benchmark_mpc(numRepeats)
%BENCHMARK_MPC Paper-style throughput comparison for Table IV horizons.
if nargin<1, numRepeats=20; end
horizons=[5 15 25 35];
controllers={'tracking','maxmin','spread'};
meanMs=zeros(numel(controllers),numel(horizons));
for c=1:numel(controllers)
    for h=1:numel(horizons)
        cfg=paper_parameters('constant',controllers{c},horizons(h));
        cfg.verbose=false;
        x=zeros(2*cfg.N,1); x(1:2:end)=0.55; x(2:2:end)=0.04;
        uPrev=zeros(cfg.N,1); iPreview=24.6*ones(cfg.p,1);
        times=zeros(numRepeats,1);
        for k=1:numRepeats
            [u,info]=mpc_step(x,iPreview,uPrev,cfg);
            times(k)=info.solveTime_s;
            uPrev=u;
        end
        meanMs(c,h)=1000*mean(times);
    end
end
T=array2table(meanMs,'VariableNames',compose('p%d',horizons), ...
    'RowNames',controllers);
disp(T);
end
