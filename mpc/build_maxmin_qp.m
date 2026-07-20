function qp=build_maxmin_qp(pred,cfg,softVoltage)
%BUILD_MAXMIN_QP Compatibility wrapper for the true max-min formulation.
if nargin<3, softVoltage=false; end
qp=build_qp_maxmin(pred,cfg,softVoltage);
end
