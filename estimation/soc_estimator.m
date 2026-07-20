function xHat = soc_estimator(xPrevious,iPack,u,voltage,Ts,cells)
%SOC_ESTIMATOR Lightweight EKF for optional state-estimation studies.
% The paper assumes full-state feedback; simulations use true state by default.
persistent P
N=numel(cells); if isempty(P), P=repmat(1e-4*eye(2),1,1,N); end
xHat=zeros(size(xPrevious)); Q=diag([1e-9 1e-7]); Rv=1e-4;
for n=1:N
    idx=2*n-1:2*n; x=xPrevious(idx);
    [xPred,~]=battery_cell_nonlinear(x,iPack,u(n),Ts,cells(n),[0;0]);
    lin=linearize_cell_model(x,iPack,u(n),Ts,cells(n));
    Ppred=lin.Ad*P(:,:,n)*lin.Ad'+Q;
    C=linearize_cell_model(xPred,iPack,u(n),Ts,cells(n)).Cd;
    innovation=voltage(n)-measurement_model(xPred,iPack,u(n),cells(n));
    K=Ppred*C'/(C*Ppred*C'+Rv);
    xHat(idx)=xPred+K*innovation;
    P(:,:,n)=(eye(2)-K*C)*Ppred;
end
end
