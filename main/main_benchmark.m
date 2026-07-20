function T=main_benchmark()
%MAIN_BENCHMARK Run the Table-IV-style solver throughput benchmark.
init_project;
T=benchmark_mpc(20);
root=fileparts(fileparts(mfilename('fullpath')));
out=fullfile(root,'results','generated'); if ~isfolder(out), mkdir(out); end
writetable(T,fullfile(out,'TableIV_benchmark.csv'),'WriteRowNames',true);
end
