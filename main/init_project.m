function init_project()
%INIT_PROJECT Add project folders and verify dependencies.
root=fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(root));
if exist('quadprog','file')~=2
    warning('quadprog is unavailable. Install/enable Optimization Toolbox.');
end
fprintf('Project initialized: %s\n',root);
end
