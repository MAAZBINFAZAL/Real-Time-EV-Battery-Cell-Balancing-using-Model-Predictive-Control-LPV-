function [H,f] = qp_cost_tracking(pred,vRef,R)
%QP_COST_TRACKING Return tracking objective matrices.
H=2*(pred.G'*pred.G+R);
f=2*pred.G'*(pred.yAffine-vRef(:));
end
