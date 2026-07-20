function [H,f] = qp_cost_spread(N,p,R)
%QP_COST_SPREAD Return objective matrices before constraints.
H=zeros(N+2*p); H(1:N,1:N)=2*R;
f=zeros(N+2*p,1); f(N+(1:p))=-1; f(N+p+(1:p))=1;
end
