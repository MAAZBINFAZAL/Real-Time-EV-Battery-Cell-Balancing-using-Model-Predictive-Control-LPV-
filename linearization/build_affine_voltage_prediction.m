function pred = build_affine_voltage_prediction(x0,iPreview,uHat,cfg)
%BUILD_AFFINE_VOLTAGE_PREDICTION Build Y = yAffine + G*u.
% The balancing current is constant across the complete horizon.

N=cfg.N; p=cfg.p;
if isscalar(iPreview), iPreview=repmat(iPreview,p,1); end
if numel(iPreview) < p, iPreview(end+1:p)=iPreview(end); end
uHat=uHat(:);
G=zeros(N*p,N);
yNom=zeros(N*p,1);
xNom=zeros(2*N,p);

for n=1:N
    idx=2*n-1:2*n;
    xBar=x0(idx);
    sensitivity=zeros(2,1);
    for j=1:p
        iJ=iPreview(j);
        lin=linearize_cell_model(xBar,iJ,uHat(n),cfg.Ts,cfg.cells(n));
        [xBarNext,~]=battery_cell_nonlinear(xBar,iJ,uHat(n),cfg.Ts,cfg.cells(n),[0;0]);
        sensitivity=lin.Ad*sensitivity+lin.Bd;

        linOut=linearize_cell_model(xBarNext,iJ,uHat(n),cfg.Ts,cfg.cells(n));
        vBar=measurement_model(xBarNext,iJ,uHat(n),cfg.cells(n));
        row=(j-1)*N+n;
        yNom(row)=vBar;
        G(row,n)=linOut.Cd*sensitivity+linOut.Dd;
        xNom(idx,j)=xBarNext;
        xBar=xBarNext;
    end
end

pred.G=G;
pred.yNom=yNom;
pred.yAffine=yNom-G*uHat;
pred.xNom=xNom;
pred.uHat=uHat;
pred.iPreview=iPreview(:);
pred.N=N;
pred.p=p;
end
