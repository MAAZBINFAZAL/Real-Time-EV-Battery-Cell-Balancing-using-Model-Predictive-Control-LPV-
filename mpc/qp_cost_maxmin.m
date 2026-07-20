function [H,f] = qp_cost_maxmin(N,p,R)
%QP_COST_MAXMIN Return objective matrices before constraints.
H=zeros(N+p); H(1:N,1:N)=2*R;
f=zeros(N+p,1); f(N+1:end)=-1;
end
