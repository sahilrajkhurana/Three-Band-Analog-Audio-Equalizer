%% Multiple-Feedback Active Band-Pass Filter
% Author: Sahil Raj
% Institution: IIT Madras
% Project: Three-Band Analog Audio Equalizer
% Design: 100 Hz Bass Channel

clc;
clear;
close all;

%% Component Values

Ra = 15.9e3;
Rb = 5.3e3;
Rc = 63.7e3;
C = 100e-9;

%% Transfer Function

num = [-1/(Ra*C), 0];

den = [1, 2/(Rc*C), ...
       (Ra+Rb)/(Ra*Rb*Rc*C^2)];

H = tf(num, den);

disp('Transfer Function:');
H

%% Calculate Filter Parameters

w0 = sqrt(den(3));
f0 = w0/(2*pi);

BW_rad = den(2);
BW_Hz = BW_rad/(2*pi);

Q = w0/BW_rad;

Gain = Rc/(2*Ra);
Gain_dB = 20*log10(Gain);

%% Calculate Cutoff Frequencies

wL = (sqrt(BW_rad^2 + 4*w0^2) - BW_rad)/2;
wH = (sqrt(BW_rad^2 + 4*w0^2) + BW_rad)/2;

fL = wL/(2*pi);
fH = wH/(2*pi);

%% Display Results

fprintf('Center Frequency: %.2f Hz\n', f0);
fprintf('Bandwidth: %.2f Hz\n', BW_Hz);
fprintf('Quality Factor: %.3f\n', Q);
fprintf('Peak Gain: %.3f V/V\n', Gain);
fprintf('Peak Gain: %.2f dB\n', Gain_dB);
fprintf('Lower Cutoff: %.2f Hz\n', fL);
fprintf('Upper Cutoff: %.2f Hz\n', fH);

%% Frequency Response

f = logspace(0, 3, 1000);
w = 2*pi*f;

[mag, phase] = bode(H, w);

mag_dB = 20*log10(squeeze(mag));
phase = squeeze(phase);

%% Magnitude Response

figure;

semilogx(f, mag_dB, 'LineWidth', 1.8);
hold on;
grid on;

xline(f0, '--', 'Center Frequency');
xline(fL, '--', 'Lower Cutoff');
xline(fH, '--', 'Upper Cutoff');
yline(Gain_dB-3.0103, '--', '-3 dB Level');

xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('100 Hz Active Band-Pass Filter');

%% Phase Response

figure;

semilogx(f, phase, 'LineWidth', 1.8);
grid on;

xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Response of Active Band-Pass Filter');
