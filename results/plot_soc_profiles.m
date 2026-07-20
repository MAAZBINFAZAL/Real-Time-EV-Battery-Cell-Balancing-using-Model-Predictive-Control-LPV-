function plot_soc_profiles(SOC,Ts)
t=(0:size(SOC,2)-1)*Ts; figure; plot(t,SOC','LineWidth',1.2); grid on;
xlabel('Time [s]'); ylabel('SOC [-]'); title('SOC profiles');
end
