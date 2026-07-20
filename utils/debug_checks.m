function debug_checks(result)
%DEBUG_CHECKS Raise errors for invalid simulation data.
assert(all(isfinite(result.state),'all'),'State contains nonfinite values.');
assert(all(isfinite(result.voltage),'all'),'Voltage contains nonfinite values.');
assert(max(abs(sum(result.balancingCurrent,1)))<1e-5,'Charge conservation failed.');
end
