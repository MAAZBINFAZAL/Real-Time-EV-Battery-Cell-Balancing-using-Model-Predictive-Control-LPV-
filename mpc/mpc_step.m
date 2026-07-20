function [u,info] = mpc_step(x,iPreview,uPrevious,cfg)
%MPC_STEP One receding-horizon control update.

if strcmpi(cfg.controller,'none')
    u=zeros(cfg.N,1);
    info=struct('exitflag',1,'solveTime_s',0,'softVoltage',false, ...
        'predictedVoltage',[],'slackVoltage',0);
    return;
end

pred=build_affine_voltage_prediction(x,iPreview,uPrevious,cfg);
qp=make_qp(false);
[z,solverInfo]=solve_qp(qp,cfg,[]);
if solverInfo.exitflag<=0
    qp=make_qp(true);
    [z,solverInfo]=solve_qp(qp,cfg,[]);
end

u=z(1:cfg.N);
% Remove only floating-point equality residue.
u=u-mean(u);
info=solverInfo;
info.predictedVoltage=pred.yAffine+pred.G*u;
info.slackVoltage=0;
if qp.softVoltage && numel(z)>cfg.N, info.slackVoltage=z(end); end
info.sumCurrent=sum(u);

    function q=make_qp(soft)
        switch lower(char(cfg.controller))
            case {'tracking','jt'}
                vRef=nominal_reference_trajectory(x,iPreview,cfg);
                q=build_qp_tracking(pred,vRef,cfg,soft);
            case {'maxmin','jm'}
                q=build_qp_maxmin(pred,cfg,soft);
            case {'spread','jdelta','minimum_bound'}
                q=build_qp_spread(pred,cfg,soft);
            otherwise
                error('Unknown controller: %s',cfg.controller);
        end
    end
end

function vRef=nominal_reference_trajectory(x,iPreview,cfg)
N=cfg.N; p=cfg.p;
if isscalar(iPreview), iPreview=repmat(iPreview,p,1); end
xMat=reshape(x,2,N);
xNom=mean(xMat,2);
vRef=zeros(N*p,1);
for j=1:p
    [xNom,~]=battery_cell_nonlinear(xNom,iPreview(j),0,cfg.Ts, ...
        cfg.nominalCell,[0;0]);
    v=measurement_model(xNom,iPreview(j),0,cfg.nominalCell);
    vRef((j-1)*N+1:j*N)=v;
end
end
