function filename=save_fig(fig,filename)
%SAVE_FIG Save a figure at publication resolution.
if nargin<1 || isempty(fig), fig=gcf; end
if nargin<2, filename=fullfile(pwd,'results','generated','figure.png'); end
folder=fileparts(filename); if ~isfolder(folder), mkdir(folder); end
exportgraphics(fig,filename,'Resolution',300);
end
