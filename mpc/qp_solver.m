function [z,info]=qp_solver(qp,cfg,z0)
%QP_SOLVER Compatibility wrapper.
if nargin<3, z0=[]; end
[z,info]=solve_qp(qp,cfg,z0);
end
