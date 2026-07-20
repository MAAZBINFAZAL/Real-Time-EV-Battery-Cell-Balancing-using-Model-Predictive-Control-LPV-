function qp = build_qp_spread(pred,cfg,softVoltage)
%BUILD_QP_SPREAD Slack-variable QP for Eq. (14).
if nargin < 3, softVoltage=false; end
N=cfg.N; p=cfg.p; r=cfg.weights.spread;
iLow=N+(1:p); iHigh=N+p+(1:p);
nz=N+2*p+double(softVoltage);
H=zeros(nz); H(1:N,1:N)=2*r*eye(N);
f=zeros(nz,1); f(iLow)=-1; f(iHigh)=1;
if softVoltage, H(end,end)=2*cfg.weights.softVoltage; end

Alow=zeros(N*p,nz); Alow(:,1:N)=-pred.G;
Ahigh=zeros(N*p,nz); Ahigh(:,1:N)=pred.G;
for j=1:p
    rows=(j-1)*N+1:j*N;
    Alow(rows,iLow(j))=1;       % low <= y
    Ahigh(rows,iHigh(j))=-1;    % y <= high
end
blow=pred.yAffine;
bhigh=-pred.yAffine;
[Avol,bvol]=qp_constraints(pred,cfg.vmin,nz,soft_index(softVoltage,nz));
A=[Alow;Ahigh;Avol]; b=[blow;bhigh;bvol];
Aeq=zeros(1,nz); Aeq(1:N)=1; beq=0;
lb=-inf(nz,1); ub=inf(nz,1); lb(1:N)=cfg.umin; ub(1:N)=cfg.umax;
lb([iLow iHigh])=0; ub([iLow iHigh])=5;
if softVoltage, lb(end)=0; end
qp=struct('H',H,'f',f,'A',A,'b',b,'Aeq',Aeq,'beq',beq, ...
    'lb',lb,'ub',ub,'name','spread','softVoltage',softVoltage);
end
function idx=soft_index(flag,nz)
if flag, idx=nz; else, idx=[]; end
end
