function [z,info] = solve_qp(qp,cfg,z0)
%SOLVE_QP Solve a convex QP using quadprog.
if nargin < 3, z0=[]; end
if exist('quadprog','file')~=2
    error('Optimization Toolbox is required: quadprog was not found.');
end
H=(qp.H+qp.H')/2 + cfg.weights.regularization*eye(size(qp.H));
options=optimoptions('quadprog','Display',cfg.solver.display, ...
    'Algorithm',cfg.solver.algorithm, ...
    'ConstraintTolerance',cfg.solver.constraintTolerance, ...
    'OptimalityTolerance',cfg.solver.optimalityTolerance);
tStart=tic;
[z,fval,exitflag,output,lambda]=quadprog(H,qp.f,qp.A,qp.b, ...
    qp.Aeq,qp.beq,qp.lb,qp.ub,z0,options);
solveTime=toc(tStart);
if isempty(z), z=zeros(size(qp.f)); end
info=struct('fval',fval,'exitflag',exitflag,'output',output, ...
    'lambda',lambda,'solveTime_s',solveTime,'softVoltage',qp.softVoltage);
end
