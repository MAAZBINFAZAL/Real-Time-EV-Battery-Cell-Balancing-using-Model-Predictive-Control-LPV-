function T = generate_tables(input)
%GENERATE_TABLES Display a result or comparison table.
if isstruct(input) && isfield(input,'table')
    T=input.table;
elseif isstruct(input) && isfield(input,'metrics')
    m=input.metrics;
    T=struct2table(m,'AsArray',true);
else
    error('Input must be a result or comparison structure.');
end
disp(T);
end
