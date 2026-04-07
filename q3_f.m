% Problem 3(f): plots for the band-pass filter
% System transfer function:
%   H(s) = R * omega_H * s / ((s + omega_H) * (s + omega_L))
%
% With
%   lambda = omega_L + omega_H
%   R = (omega_L + omega_H) / omega_H
%   omega_0^2 = omega_L * omega_H
%
% Frequency response:
%   |H(i omega)| = lambda * omega / sqrt((omega_0^2 - omega^2)^2 + lambda^2 * omega^2)
%   phase H(i omega) = atan((omega_0^2 - omega^2) / (lambda * omega))
%
% Chosen parameters:
%   omega_L = 2, omega_H = 8, omega_0 = 4, lambda = 10, R = 1.25

clear;
close all;
clc;

output_dir = fullfile('output', 'q3_f');
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

omega_L = 2;
omega_H = 8;
omega_0 = 4;
lambda = 10;
R = 1.25;

omega = linspace(0.001, 20, 4000);

magnitude = lambda .* omega ./ sqrt((omega_0^2 - omega.^2).^2 + lambda^2 .* omega.^2);
phase = atan((omega_0^2 - omega.^2) ./ (lambda .* omega));

mag_at_w0 = lambda * omega_0 / sqrt((omega_0^2 - omega_0^2)^2 + lambda^2 * omega_0^2);
phase_at_w0 = atan((omega_0^2 - omega_0^2) / (lambda * omega_0));

report = sprintf([ ...
    'Problem 3(f): Band-pass filter plots\n' ...
    'Chosen parameters:\n' ...
    'omega_L = %.4f\n' ...
    'omega_H = %.4f\n' ...
    'omega_0 = %.4f\n' ...
    'lambda = %.4f\n' ...
    'R = %.4f\n\n' ...
    'Transfer function:\n' ...
    'H(s) = R * omega_H * s / ((s + omega_H) * (s + omega_L))\n\n' ...
    'Magnitude response:\n' ...
    '|H(i omega)| = lambda * omega / sqrt((omega_0^2 - omega^2)^2 + lambda^2 * omega^2)\n\n' ...
    'Phase response:\n' ...
    'phase H(i omega) = atan((omega_0^2 - omega^2) / (lambda * omega))\n\n' ...
    'At omega = omega_0 = %.4f:\n' ...
    '|H(i omega_0)| = %.4f\n' ...
    'phase H(i omega_0) = %.4f rad\n' ...
    'phase H(i omega_0) = %.4f degrees\n\n' ...
    'Conclusion: the response is small for omega << omega_0 and omega >> omega_0,\n' ...
    'reaches its maximum value 1 at omega = omega_0, and the phase is 0 at omega_0.\n'], ...
    omega_L, omega_H, omega_0, lambda, R, omega_0, mag_at_w0, phase_at_w0, rad2deg(phase_at_w0));

fprintf('%s', report);

fid = fopen(fullfile(output_dir, 'report.txt'), 'w');
fprintf(fid, '%s', report);
fclose(fid);

fig1 = figure('Color', 'w');
plot(omega, magnitude, 'b', 'LineWidth', 1.5);
hold on;
plot(omega_0, mag_at_w0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('|H(i\omega)|');
title('Magnitude Response for Problem 3(f)');
xline(omega_L, '--k', '\omega_L = 2', 'LabelVerticalAlignment', 'middle');
xline(omega_0, '--r', '\omega_0 = 4', 'LabelVerticalAlignment', 'middle');
xline(omega_H, '--k', '\omega_H = 8', 'LabelVerticalAlignment', 'middle');
yline(1, '--g', '1', 'LabelHorizontalAlignment', 'left');
saveas(fig1, fullfile(output_dir, 'magnitude.png'));
savefig(fig1, fullfile(output_dir, 'magnitude.fig'));

fig2 = figure('Color', 'w');
plot(omega, phase, 'm', 'LineWidth', 1.5);
hold on;
plot(omega_0, phase_at_w0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('phase H(i\omega) (rad)');
title('Phase Response for Problem 3(f)');
xline(omega_L, '--k', '\omega_L = 2', 'LabelVerticalAlignment', 'middle');
xline(omega_0, '--r', '\omega_0 = 4', 'LabelVerticalAlignment', 'middle');
xline(omega_H, '--k', '\omega_H = 8', 'LabelVerticalAlignment', 'middle');
yline(0, '--g', '0', 'LabelHorizontalAlignment', 'left');
saveas(fig2, fullfile(output_dir, 'phase.png'));
savefig(fig2, fullfile(output_dir, 'phase.fig'));

fig3 = figure('Color', 'w');
subplot(2, 1, 1);
plot(omega, magnitude, 'b', 'LineWidth', 1.5);
hold on;
plot(omega_0, mag_at_w0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('|H(i\omega)|');
title('Magnitude Response');

subplot(2, 1, 2);
plot(omega, phase, 'm', 'LineWidth', 1.5);
hold on;
plot(omega_0, phase_at_w0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on;
xlabel('\omega (rad/s)');
ylabel('phase H(i\omega) (rad)');
title('Phase Response');
saveas(fig3, fullfile(output_dir, 'combined.png'));
savefig(fig3, fullfile(output_dir, 'combined.fig'));
