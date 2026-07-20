function logging_tools(message,varargin)
%LOGGING_TOOLS Timestamped console logger.
fprintf('[%s] ',datestr(now,'HH:MM:SS'));
fprintf(message,varargin{:}); fprintf('\n');
end
