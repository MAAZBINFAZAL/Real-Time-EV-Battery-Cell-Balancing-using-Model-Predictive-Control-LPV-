function dx = pack_dynamics(x,iPack,u,cells)
%PACK_DYNAMICS Continuous-time pack dynamics.
N = numel(cells);
dx = zeros(2*N,1);
for n = 1:N
    idx = 2*n-1:2*n;
    s=x(idx(1)); Vp=x(idx(2));
    [~,Rp,Cp] = ecm_parameters_from_soc(s,cells(n));
    iCell=iPack+u(n);
    dx(idx)=[-cells(n).eta*iCell/(3600*cells(n).C_Ah); ...
             -Vp/(Rp*Cp)+iCell/Cp];
end
end
