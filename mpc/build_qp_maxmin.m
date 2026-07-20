function qp = build_qp_maxmin(pred,cfg,softVoltage)
%BUILD_QP_MAXMIN Slack-variable QP for Eq. (12).
if nargin < 3, softVoltage=false; end
N=cfg.N; p=cfg.p; r=cfg.weights.maxmin;
nz=N+p+double(softVoltage);
H=zeros(nz); H(1:N,1:N)=2*r*eye(N);
f=zeros(nz,1); f(N+1:N+p)=-1;
if softVoltage, H(end,end)=2*cfg.weights.softVoltage; end

% epsilon_j <= y_n(k+j): -G*u + epsilon_j <= yAffine
Amin=zeros(N*p,nz);
Amin(:,1:N)=-pred.G;
for j=1:p
    rows=(j-1)*N+1:j*N;
    Amin(rows,N+j)=1;
end
bmin=pred.yAffine;
[Avol,bvol]=qp_constraints(pred,cfg.vmin,nz,soft_index(softVoltage,nz));
A=[Amin;Avol]; b=[bmin;bvol];
Aeq=zeros(1,nz); Aeq(1:N)=1; beq=0;
lb=-inf(nz,1); ub=inf(nz,1); lb(1:N)=cfg.umin; ub(1:N)=cfg.umax;
lb(N+1:N+p)=0; ub(N+1:N+p)=5;
if softVoltage, lb(end)=0; end
qp=struct('H',H,'f',f,'A',A,'b',b,'Aeq',Aeq,'beq',beq, ...
    'lb',lb,'ub',ub,'name','maxmin','softVoltage',softVoltage);
end
function idx=soft_index(flag,nz)
if flag, idx=nz; else, idx=[]; end
end
