function [Avol,bvol] = qp_constraints(pred,vmin,nDecision,softIndex)
%QP_CONSTRAINTS Construct lower-voltage inequalities.
Avol=zeros(numel(pred.yAffine),nDecision);
Avol(:,1:pred.N)=-pred.G;
bvol=pred.yAffine-vmin;
if nargin >= 4 && ~isempty(softIndex)
    Avol(:,softIndex)=-1;
end
end
