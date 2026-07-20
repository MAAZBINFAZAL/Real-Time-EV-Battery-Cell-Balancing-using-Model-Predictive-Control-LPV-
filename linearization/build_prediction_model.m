function [Phi,Gamma] = build_prediction_model(A,B,Np,constantInput)
%BUILD_PREDICTION_MODEL Generic lifted state prediction matrices.
if nargin < 4, constantInput=false; end
nx=size(A,1); nu=size(B,2);
Phi=zeros(nx*Np,nx);
if constantInput, Gamma=zeros(nx*Np,nu); else, Gamma=zeros(nx*Np,nu*Np); end
for i=1:Np
    rows=(i-1)*nx+1:i*nx;
    Phi(rows,:)=A^i;
    if constantInput
        block=zeros(nx,nu);
        for j=1:i, block=block+A^(i-j)*B; end
        Gamma(rows,:)=block;
    else
        for j=1:i
            cols=(j-1)*nu+1:j*nu;
            Gamma(rows,cols)=A^(i-j)*B;
        end
    end
end
end
