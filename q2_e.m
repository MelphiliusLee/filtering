% Problem 2(e): demonstration of the high-pass filter design
% System:
%   x(t) + omega_c * integral_0^t x(tau) dtau = u(t)
%   y(t) = x(t)
%
% Using z(t) = integral_0^t x(tau) dtau gives:
%   z_dot = x = u - omega_c * z
%   y = x = u - omega_c * z
%   z(0) = 0
%
% Chosen design:
%   omega_c = 3
%   u(t) = sin(t) + sin(10t)

clear;
close all;
clc;

output_dir = fullfile('output', 'q2_e');
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

omega_c = 3;

% Input signal u(t) = sin(t) + sin(10t)
t = linspace(0, 20, 4000);
u = sin(t) + sin(10 * t);

% Simulate z_dot = u(t) - omega_c * z, z(0) = 0
u_fun = @(tau) sin(tau) + sin(10 * tau);
odefun = @(tau, z) u_fun(tau) - omega_c * z;
[t_sol, z_sol] = ode45(odefun, [t(1) t(end)], 0);
z_interp = interp1(t_sol, z_sol, t, 'linear');
y = u - omega_c * z_interp;

% Frequency response values at the two frequencies present in the input
w1 = 1;
w2 = 10;
H1 = 1i * w1 / (1i * w1 + omega_c);
H2 = 1i * w2 / (1i * w2 + omega_c);

mag1 = abs(H1);
mag2 = abs(H2);
phase1 = angle(H1);
phase2 = angle(H2);

report = sprintf([ ...
    'Problem 2(e): High-pass filter demonstration\n' ...
    'Chosen cutoff frequency: omega_c = %.4f\n\n' ...
    'Input: u(t) = sin(t) + sin(10t)\n' ...
    'Filter gain at omega = 1:  |H(i)|     = %.4f\n' ...
    'Filter gain at omega = 10: |H(i10)|   = %.4f\n' ...
    'Phase at omega = 1:        angle(H(i))   = %.4f rad\n' ...
    'Phase at omega = 10:       angle(H(i10)) = %.4f rad\n\n' ...
    'Steady-state output:\n' ...
    'y_ss(t) = %.4f sin(t %+.4f) + %.4f sin(10t %+.4f)\n\n' ...
    'Conclusion: the low-frequency component at omega = 1 is strongly\n' ...
    'attenuated, while the high-frequency component at omega = 10 passes\n' ...
    'through with relatively small attenuation.\n'], ...
    omega_c, mag1, mag2, phase1, phase2, mag1, phase1, mag2, phase2);

fprintf('%s', report);

fid = fopen(fullfile(output_dir, 'report.txt'), 'w');
fprintf(fid, '%s', report);
fclose(fid);

% Plot input and output
fig1 = figure('Color', 'w');

subplot(2, 1, 1);
plot(t, u, 'k', 'LineWidth', 1.2);
grid on;
xlabel('Time t');
ylabel('u(t)');
title('Input Signal');

subplot(2, 1, 2);
plot(t, y, 'b', 'LineWidth', 1.2);
grid on;
xlabel('Time t');
ylabel('y(t)');
title('Output of the Designed High-Pass Filter');
saveas(fig1, fullfile(output_dir, 'input_output.png'));
savefig(fig1, fullfile(output_dir, 'input_output.fig'));

% Compare input and output on the same axes after the transient
fig2 = figure('Color', 'w');
idx = t >= 10;
plot(t(idx), u(idx), '--', 'Color', [0.2 0.2 0.2], 'LineWidth', 1.0);
hold on;
plot(t(idx), y(idx), 'r', 'LineWidth', 1.4);
grid on;
xlabel('Time t');
ylabel('Amplitude');
title('Input and Output After the Transient');
legend('u(t)', 'y(t)', 'Location', 'best');
saveas(fig2, fullfile(output_dir, 'after_transient.png'));
savefig(fig2, fullfile(output_dir, 'after_transient.fig'));

% Simple frequency-domain illustration using FFT
dt = t(2) - t(1);
N = numel(t);
f = (0:N-1) / (N * dt);
U = abs(fft(u)) / N;
Y = abs(fft(y)) / N;
w = 2 * pi * f;

fig3 = figure('Color', 'w');
plot(w(1:300), U(1:300), 'k--', 'LineWidth', 1.1);
hold on;
plot(w(1:300), Y(1:300), 'b', 'LineWidth', 1.3);
grid on;
xlabel('\omega (rad/s)');
ylabel('Magnitude');
title('Spectrum Comparison for Problem 2(e)');
legend('|U(\omega)|', '|Y(\omega)|', 'Location', 'best');
xlim([0 20]);
saveas(fig3, fullfile(output_dir, 'spectrum.png'));
savefig(fig3, fullfile(output_dir, 'spectrum.fig'));
