function export_table_figure(T, titleText, outputFile)
%EXPORT_TABLE_FIGURE Render a MATLAB table as a clean PNG image.

if ~istable(T), error('Input must be a MATLAB table.'); end

rowNames = T.Properties.RowNames;
includeRows = ~isempty(rowNames);
headers = T.Properties.VariableNames;
if includeRows
    headers = [{'Row'}, headers];
end

nRows = height(T);
nCols = width(T) + includeRows;
cellText = cell(nRows,nCols);

for r = 1:nRows
    cOut = 1;
    if includeRows
        cellText{r,cOut} = rowNames{r};
        cOut = cOut + 1;
    end
    for c = 1:width(T)
        value = T{r,c};
        if iscell(value), value = value{1}; end
        if isstring(value) || ischar(value)
            textValue = char(string(value));
        elseif isnumeric(value) || islogical(value)
            if isscalar(value)
                textValue = sprintf('%.6g',value);
            else
                textValue = mat2str(value);
            end
        else
            textValue = char(string(value));
        end
        cellText{r,cOut} = textValue;
        cOut = cOut + 1;
    end
end

fig = figure('Color','w','Visible','off','Position',[100 100 1200 120+55*(nRows+1)]);
ax = axes(fig,'Position',[0.03 0.05 0.94 0.82]);
axis(ax,[0 nCols 0 nRows+1]);
axis(ax,'off');
hold(ax,'on');

for c = 0:nCols
    plot(ax,[c c],[0 nRows+1],'k-','LineWidth',0.8);
end
for r = 0:nRows+1
    plot(ax,[0 nCols],[r r],'k-','LineWidth',0.8);
end

for c = 1:nCols
    text(ax,c-0.5,nRows+0.5,headers{c},'HorizontalAlignment','center', ...
        'VerticalAlignment','middle','FontWeight','bold','Interpreter','none');
end
for r = 1:nRows
    y = nRows-r+0.5;
    for c = 1:nCols
        text(ax,c-0.5,y,cellText{r,c},'HorizontalAlignment','center', ...
            'VerticalAlignment','middle','Interpreter','none');
    end
end
annotation(fig,'textbox',[0.03 0.89 0.94 0.08],'String',titleText, ...
    'EdgeColor','none','HorizontalAlignment','center','FontWeight','bold', ...
    'FontSize',12,'Interpreter','none');
exportgraphics(fig,outputFile,'Resolution',300);
close(fig);
end
