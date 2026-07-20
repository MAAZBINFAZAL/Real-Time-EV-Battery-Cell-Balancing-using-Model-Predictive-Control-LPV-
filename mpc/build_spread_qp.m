function qp=build_spread_qp(pred,cfg,softVoltage)
%BUILD_SPREAD_QP Compatibility wrapper.
if nargin<3, softVoltage=false; end
qp=build_qp_spread(pred,cfg,softVoltage);
end
