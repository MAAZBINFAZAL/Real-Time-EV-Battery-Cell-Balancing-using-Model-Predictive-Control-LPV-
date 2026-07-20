function qp = build_qp_tracking(pred,vRef,cfg,softVoltage)
%BUILD_QP_TRACKING Condensed QP for Eq. (10).
if nargin < 4, softVoltage=false; end
N=cfg.N; r=cfg.weights.tracking;
E=pred.yAffine-vRef(:);
H=2*(pred.G'*pred.G+r*eye(N));
f=2*pred.G'*E;
nz=N;
if softVoltage
    nz=N+1; H(nz,nz)=2*cfg.weights.softVoltage; f(nz,1)=0;
end
[A,b]=qp_constraints(pred,cfg.vmin,nz,ternary(softVoltage,nz,[]));
Aeq=zeros(1,nz); Aeq(1:N)=1; beq=0;
lb=-inf(nz,1); ub=inf(nz,1); lb(1:N)=cfg.umin; ub(1:N)=cfg.umax;
if softVoltage, lb(end)=0; end
qp=pack_qp(H,f,A,b,Aeq,beq,lb,ub,'tracking',softVoltage);
end

function value=ternary(cond,a,b)
if cond, value=a; else, value=b; end
end
function qp=pack_qp(H,f,A,b,Aeq,beq,lb,ub,name,soft)
qp=struct('H',H,'f',f,'A',A,'b',b,'Aeq',Aeq,'beq',beq, ...
    'lb',lb,'ub',ub,'name',name,'softVoltage',soft);
end
