function test_battery_model()
cellParam=cell_parameters_nominal(); x=[1;0];
[xn,v]=battery_cell_nonlinear(x,25,0,1,cellParam,[0;0]);
assert(xn(1)<x(1)); assert(xn(2)>0); assert(v>3.9 && v<4.3);
fprintf('test_battery_model: PASS\n');
end
