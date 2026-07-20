function plot_balancing_currents(U,Ts)
t=(0:size(U,2)-1)*Ts; figure; plot(t,U','LineWidth',1.2); grid on;
xlabel('Time [s]'); ylabel('Balancing current [A]'); title('Balancing currents');
end
