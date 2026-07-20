function [xNext, voltage, aux] = battery_pack_step(x, iPack, u, cfg)
%BATTERY_PACK_STEP Advance all heterogeneous cells by one sample.

N = cfg.N;
if numel(x) ~= 2*N
    error('battery_pack_step:InvalidStateSize', ...
        'State vector must contain exactly 2*N elements.');
end
if numel(u) ~= N
    error('battery_pack_step:InvalidInputSize', ...
        'Balancing-current vector must contain exactly N elements.');
end
x=x(:); u=u(:);
xNext=zeros(2*N,1);
voltage=zeros(N,1);
auxTemplate=struct('Voc',0,'Ro',0,'Rp',0,'Cp',0, ...
    'iCell',0,'sDot',0,'VpDot',0);
aux=repmat(auxTemplate,N,1);

for n=1:N
    idx=(2*n-1):(2*n);
    noise=[cfg.processNoiseSOCStd*randn; cfg.processNoiseVpStd*randn];
    [xCellNext,cellVoltage,cellAux]=battery_cell_nonlinear( ...
        x(idx),iPack,u(n),cfg.Ts,cfg.cells(n),noise);
    xNext(idx)=xCellNext;
    voltage(n)=cellVoltage;
    aux(n)=cellAux;
end
end
