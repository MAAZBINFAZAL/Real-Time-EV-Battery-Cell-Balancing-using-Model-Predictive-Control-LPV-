function [A,B,C,D] = jacobian_numeric(x,i,u,Ts,cellParam)
%JACOBIAN_NUMERIC Finite-difference discrete model Jacobian.
epsX=1e-6; epsU=1e-6;
[x0,v0]=battery_cell_nonlinear(x,i,u,Ts,cellParam,[0;0]);
A=zeros(2); B=zeros(2,1); C=zeros(1,2);
for q=1:2
    xp=x; xp(q)=xp(q)+epsX;
    [xn,vn]=battery_cell_nonlinear(xp,i,u,Ts,cellParam,[0;0]);
    A(:,q)=(xn-x0)/epsX;
    C(q)=(vn-v0)/epsX;
end
[xn,vn]=battery_cell_nonlinear(x,i,u+epsU,Ts,cellParam,[0;0]);
B=(xn-x0)/epsU;
D=(vn-v0)/epsU;
end
