function plot_voltage_profiles(V,Ts)
t=(0:size(V,2)-1)*Ts; figure; plot(t,V','LineWidth',1.2); grid on;
xlabel('Time [s]'); ylabel('Voltage [V]'); title('Voltage profiles');
end
