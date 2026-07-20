function [y,mu,sigma]=normalize_signals(x,mu,sigma)
%NORMALIZE_SIGNALS Standard-score normalization.
if nargin<2 || isempty(mu), mu=mean(x,2); end
if nargin<3 || isempty(sigma), sigma=std(x,0,2); end
sigma=max(sigma,eps); y=(x-mu)./sigma;
end
