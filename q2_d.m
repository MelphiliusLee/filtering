% Problem 2(d): plots for the first-order high-pass filter
% System:
%   x(t) + omega_c * integral_0^t x(tau) dtau = u(t)
%   y(t) = x(t)
%
% Chosen parameter:
%   omega_c = 3
%
% Transfer function:
%   H(s) = s / (s + omega_c)
%
% Frequency response:
%   |H(i omega)| = omega / sqrt(omega_c^2 + omega^2)
%   phase H(i omega) = pi/2 - atan(omega / omega_c)

clear;
close all;
clc;

output_dir = fullfile('output', 'q2_d');
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

omega_c = 3;
omega = linspace(0, 20, 4000);

magnitude = omega ./ sqrt(omega_c^2 + omega.^2);
phase = pi / 2 - atan(omega / omega_c);

mag_at_wc = omega_c / sqrt(omega_c^2 + omega_c^2);
phase_at_wc = pi / 2 - atan(omega_c / omega_c);

report = sprintf([ ...
    'Problem 2(d): High-pass filter plots\n' ...
    'Chosen cutoff frequency: omega_c = %.4f\n\n' ...
    'Transfer function:\n' ...
    'H(s) = s / (s + omega_c)\n\n' ...
    'Magnitude response:\n' ...
    '|H(i omega)| = omega / sqrt(omega_c^2 + omega^2)\n\n' ...
    'Phase response:\n' ...
    'phase H(i omega) = pi/2 - atan(omega / omega_c)\n\n' ...
    'At omega = omega_c = %.4f:\n' ...
    '|H(i omega_c)| = %.4f\n' ...
    'phase H(i omega_c) = %.4f rad\n' ...
    'phase H(i omega_c) = %.4f degrees\n\n' ...
    'Conclusion: the magnitude is close to 0 for low frequencies,\n' ...
    'approaches 1 for high frequencies, and equals 1/sqrt(2) at\n' ...
    'the cutoff frequency omega_c. The phase decreases from pi/2\n' ...
    'toward 0 as omega increases.\n'], ...
    omega_c, omega_c, mag_at_wc, phase_at_wc, rad2deg(phase_at_wc));

fprintf('%s', report);

fid = fopen(fullfile(output_dir, 'report.txt'), 'w');
fprintf(fid, '%s', report);
fclose(fid);

fig1 = figure('Color', 'w');
plot(omega, magnitude, 'b', 'LineWidth', 1.5);
hold on;
plot(omega_c, mag_at_wc, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('|H(i\omega)|');
title('Magnitude Response for Problem 2(d)');
xline(omega_c, '--k', '\omega_c = 3', 'LabelVerticalAlignment', 'middle');
yline(1 / sqrt(2), '--r', '1/\surd2', 'LabelHorizontalAlignment', 'left');
saveas(fig1, fullfile(output_dir, 'magnitude.png'));
savefig(fig1, fullfile(output_dir, 'magnitude.fig'));

fig2 = figure('Color', 'w');
plot(omega, phase, 'm', 'LineWidth', 1.5);
hold on;
plot(omega_c, phase_at_wc, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('phase H(i\omega) (rad)');
title('Phase Response for Problem 2(d)');
xline(omega_c, '--k', '\omega_c = 3', 'LabelVerticalAlignment', 'middle');
yline(pi / 4, '--r', '\pi/4', 'LabelHorizontalAlignment', 'left');
saveas(fig2, fullfile(output_dir, 'phase.png'));
savefig(fig2, fullfile(output_dir, 'phase.fig'));

fig3 = figure('Color', 'w');
subplot(2, 1, 1);
plot(omega, magnitude, 'b', 'LineWidth', 1.5);
hold on;
plot(omega_c, mag_at_wc, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('|H(i\omega)|');
title('Magnitude Response');

subplot(2, 1, 2);
plot(omega, phase, 'm', 'LineWidth', 1.5);
hold on;
plot(omega_c, phase_at_wc, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('phase H(i\omega) (rad)');
title('Phase Response');
saveas(fig3, fullfile(output_dir, 'combined.png'));
savefig(fig3, fullfile(output_dir, 'combined.fig'));
