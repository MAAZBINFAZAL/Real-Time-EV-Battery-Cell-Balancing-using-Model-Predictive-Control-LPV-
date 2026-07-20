function comparison=main_constant_current()
%MAIN_CONSTANT_CURRENT Reproduce the four steady-state cases, p=5.
init_project;
root=fileparts(fileparts(mfilename('fullpath')));
comparison=compare_controllers('constant',5,true);
export_comparison(comparison,fullfile(root,'results','generated','constant_p5.csv'));
for q=2:numel(comparison.results)
    fig=plot_paper_case(comparison.results{q});
    save_fig(fig,fullfile(root,'results','generated', ...
        sprintf('constant_%s_p5.png',comparison.table.Controller(q))));
end
save(fullfile(root,'results','generated','constant_p5.mat'),'comparison','-v7.3');
end
