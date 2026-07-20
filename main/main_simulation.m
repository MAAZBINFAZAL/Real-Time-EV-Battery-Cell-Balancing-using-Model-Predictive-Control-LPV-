function result=main_simulation()
%MAIN_SIMULATION Backward-compatible single simulation.
init_project;
result=run_case(paper_parameters('constant','maxmin',5));
plot_paper_case(result);
generate_tables(result);
end
