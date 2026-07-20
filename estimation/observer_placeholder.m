function xHat=observer_placeholder(varargin)
%OBSERVER_PLACEHOLDER Redirect to the implemented EKF.
xHat=soc_estimator(varargin{:});
end
