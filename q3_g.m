% Problem 3(g): demonstration of the band-pass filter design
% Cascade:
%   x1_dot = -omega_H * x1 + omega_H * u
%   x2(t) + omega_L * integral_0^t x2(tau) dtau = R * x1(t)
%   y(t) = x2(t)
%
% Using z(t) = integral_0^t x2(tau) dtau gives:
%   x1_dot = -omega_H * x1 + omega_H * u
%   z_dot = x2 = R * x1 - omega_L * z
%   y = x2 = R * x1 - omega_L * z
%
% Chosen parameters:
%   omega_L = 2, omega_H = 8, omega_0 = 4, lambda = 10, R = 1.25
%   u(t) = sin(t) + sin(4t) + sin(12t)

clear;
close all;
clc;

output_dir = fullfile('output', 'q3_g');
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

omega_L = 2;
omega_H = 8;
omega_0 = 4;
lambda = 10;
R = 1.25;

% Input signal u(t) = sin(t) + sin(4t) + sin(12t)
t = linspace(0, 25, 5000);
u = sin(t) + sin(4 * t) + sin(12 * t);

% Simulate the band-pass cascade with states [x1; z]
u_fun = @(tau) sin(tau) + sin(4 * tau) + sin(12 * tau);
odefun = @(tau, state) [ ...
    -omega_H * state(1) + omega_H * u_fun(tau); ...
    R * state(1) - omega_L * state(2)];

[t_sol, state_sol] = ode45(odefun, [t(1) t(end)], [0; 0]);
x1_interp = interp1(t_sol, state_sol(:, 1), t, 'linear');
z_interp = interp1(t_sol, state_sol(:, 2), t, 'linear');
y = R * x1_interp - omega_L * z_interp;

% Frequency response at the frequencies present in the input
w1 = 1;
w2 = 4;
w3 = 12;
H1 = R * omega_H * 1i * w1 / ((1i * w1 + omega_H) * (1i * w1 + omega_L));
H2 = R * omega_H * 1i * w2 / ((1i * w2 + omega_H) * (1i * w2 + omega_L));
H3 = R * omega_H * 1i * w3 / ((1i * w3 + omega_H) * (1i * w3 + omega_L));

mag1 = abs(H1);
mag2 = abs(H2);
mag3 = abs(H3);
phase1 = angle(H1);
phase2 = angle(H2);
phase3 = angle(H3);

report = sprintf([ ...
    'Problem 3(g): Band-pass filter demonstration\n' ...
    'Chosen parameters:\n' ...
    'omega_L = %.4f\n' ...
    'omega_H = %.4f\n' ...
    'omega_0 = %.4f\n' ...
    'lambda = %.4f\n' ...
    'R = %.4f\n\n' ...
    'Input: u(t) = sin(t) + sin(4t) + sin(12t)\n' ...
    'Filter gain at omega = 1:  |H(i)|      = %.4f\n' ...
    'Filter gain at omega = 4:  |H(i4)|     = %.4f\n' ...
    'Filter gain at omega = 12: |H(i12)|    = %.4f\n' ...
    'Phase at omega = 1:        angle(H(i))   = %.4f rad\n' ...
    'Phase at omega = 4:        angle(H(i4))  = %.4f rad\n' ...
    'Phase at omega = 12:       angle(H(i12)) = %.4f rad\n\n' ...
    'Steady-state output:\n' ...
    'y_ss(t) = %.4f sin(t %+.4f) + %.4f sin(4t %+.4f) + %.4f sin(12t %+.4f)\n\n' ...
    'Conclusion: the component near the band center omega_0 = 4 passes\n' ...
    'through most strongly, while the lower-frequency component omega = 1\n' ...
    'and the higher-frequency component omega = 12 are attenuated.\n'], ...
    omega_L, omega_H, omega_0, lambda, R, ...
    mag1, mag2, mag3, phase1, phase2, phase3, ...
    mag1, phase1, mag2, phase2, mag3, phase3);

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
title('Output of the Designed Band-Pass Filter');
saveas(fig1, fullfile(output_dir, 'input_output.png'));
savefig(fig1, fullfile(output_dir, 'input_output.fig'));

% Compare input and output on the same axes after the transient
fig2 = figure('Color', 'w');
idx = t >= 12;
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

% Spectrum comparison
dt = t(2) - t(1);
N = numel(t);
f = (0:N-1) / (N * dt);
U = abs(fft(u)) / N;
Y = abs(fft(y)) / N;
w = 2 * pi * f;

fig3 = figure('Color', 'w');
plot(w(1:400), U(1:400), 'k--', 'LineWidth', 1.1);
hold on;
plot(w(1:400), Y(1:400), 'b', 'LineWidth', 1.3);
grid on;
xlabel('\omega (rad/s)');
ylabel('Magnitude');
title('Spectrum Comparison for Problem 3(g)');
legend('|U(\omega)|', '|Y(\omega)|', 'Location', 'best');
xlim([0 20]);
saveas(fig3, fullfile(output_dir, 'spectrum.png'));
savefig(fig3, fullfile(output_dir, 'spectrum.fig'));
