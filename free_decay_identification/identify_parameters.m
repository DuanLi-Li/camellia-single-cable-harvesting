%% ===================== Equivalent branch-parameter identification (nonlinear least squares) =====================
% Model: m*ddx + c*dx + k*x = 0
% Method: Fit the free-decay acceleration record by nonlinear least squares and output the
%       equivalent mass m, equivalent damping c, natural frequency fn, damping ratio zeta,
%       and goodness of fit R^2.
% Window: Start at the highest peak in the record and extend forward far enough to cover the
%       decay (default 2.5 s, or to the end of the record). Peaks are used only to set the
%       window and initial values. The initial damping ratio is 2%; all final parameters
%       come from the least-squares fit.
% Preprocessing: Remove only the DC offset; no filtering is applied.
%
% Usage: Set dataFile and k below, then run the script.
%   Near-root      k = 8667.10, files sdd_928d_1.mat to sdd_928d_3.mat
%   Middle position k = 3917.00, files sdd_928z_1.mat to sdd_928z_3.mat
%   Near-free-end  k = 2290.35, files sdd_928g_1.mat to sdd_928g_3.mat
clear; clc; close all;

%% ===================== 1. Data and known stiffness =====================
dataFile   = 'sdd_928g_3.mat';
k          = 2290.35;      % Equivalent bending stiffness at this clamping position (N/m)
win_length = 2.5;          % Fitting-window length (s), or until the end of the record

S = load(dataFile);
fn_field = fieldnames(S);
st = S.(fn_field{1});
t_all = st.X.Data(:)';
a_all = st.Y.Data(:)';

fprintf('==================== Input ====================\n');
fprintf('Data file: %s\n', dataFile);
fprintf('Equivalent bending stiffness k = %.2f N/m\n', k);
fprintf('==============================================\n\n');

%% ===================== 2. Select the window starting at the highest peak =====================
fs   = 1/(t_all(2)-t_all(1));
a_dc = a_all - mean(a_all);

[pks, locs] = findpeaks(a_dc, 'MinPeakHeight', 0.2*max(a_dc), ...
                             'MinPeakDistance', round(0.07*fs));
if numel(pks) < 5
    error('Too few valid peaks. Check the data or the peak threshold.');
end
[~, imax] = max(pks);
t0 = t_all(locs(imax));                 % Time of the highest peak = window start
t1 = min(t_all(end), t0 + win_length);  % Extend forward far enough

w  = t_all >= t0 & t_all <= t1;
t  = t_all(w) - t0;                     % Set time zero at the highest peak
a  = a_all(w);
a  = a - mean(a);                       % Remove the DC offset again
n  = numel(t);

fprintf('Highest-peak time t0 = %.4f s; fitting window %.2f to %.2f s (%d samples)\n', t0, t0, t1, n);
fprintf('Sampling rate fs = %.1f Hz\n\n', fs);

%% ===================== 3. Initial values from peak features =====================
t_peaks  = t_all(locs);
Td       = mean(diff(t_peaks));            % Mean peak spacing
A0       = pks(imax);                      % Amplitude of the highest peak
zeta0    = 0.02;                           % Initial damping ratio (2%)
omega_n0 = 2*pi/Td/sqrt(1-zeta0^2);        % Initial undamped natural angular frequency
phi0     = 0;                              % Window starts at a peak, so the initial phase is 0

fprintf('Mean peak spacing Td = %.4f s\n', Td);
fprintf('Initial values: A0 = %.3f, zeta0 = %.3f, fn0 = %.3f Hz\n\n', A0, zeta0, omega_n0/(2*pi));

%% ===================== 4. Nonlinear least-squares fit =====================
acc_model = @(p, tt) p(1).*exp(-p(2)*p(3)*tt).*cos(p(3)*sqrt(1-p(2)^2)*tt + p(4));
params0   = [A0, zeta0, omega_n0, phi0];

options = optimset('MaxIter', 30000, 'MaxFunEvals', 100000, ...
                   'TolX', 1e-12, 'TolFun', 1e-12, 'Display', 'off');

params_fit = fminsearch(@(p) sum((a - acc_model(p, t)).^2), params0, options);

A_fit   = params_fit(1);
zeta    = abs(params_fit(2));
omega_n = params_fit(3);

m = k / omega_n^2;
c = 2*zeta*sqrt(m*k);

a_fit  = acc_model(params_fit, t);
SS_res = sum((a - a_fit).^2);
SS_tot = sum((a - mean(a)).^2);
R2     = 1 - SS_res/SS_tot;

fprintf('==================== Identification results ====================\n');
fprintf('Natural frequency       fn = %.3f Hz\n', omega_n/(2*pi));
fprintf('Damping ratio         zeta = %.4f (%.2f%%)\n', zeta, 100*zeta);
fprintf('Equivalent mass          m = %.4f kg\n', m);
fprintf('Equivalent damping       c = %.4f N*s/m\n', c);
fprintf('Goodness of fit         R^2 = %.2f%%\n', 100*R2);
fprintf('==================================================================\n');

%% ===================== 5. Plot =====================
figure('Color','w','Position',[100,100,900,400]);
plot(t, a, 'b-', 'LineWidth', 1.2, 'DisplayName', 'Measured acceleration');
hold on;
plot(t, a_fit, 'r--', 'LineWidth', 1.4, 'DisplayName', 'Least-squares fit');
xlabel('Time relative to the highest peak, t (s)'); ylabel('Acceleration a (m/s^2)');
title(sprintf('Nonlinear least-squares fit (R^2 = %.2f%%)', 100*R2));
legend('Location', 'best'); grid on;
