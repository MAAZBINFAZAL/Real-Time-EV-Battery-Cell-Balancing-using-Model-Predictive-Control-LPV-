function qp=build_tracking_qp(pred,vRef,cfg,softVoltage)
%BUILD_TRACKING_QP Compatibility wrapper.
if nargin<4, softVoltage=false; end
qp=build_qp_tracking(pred,vRef,cfg,softVoltage);
end
