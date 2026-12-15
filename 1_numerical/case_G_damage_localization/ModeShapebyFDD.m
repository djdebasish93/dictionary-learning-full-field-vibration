% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% Undamaged Displacement Response (Analytical)

% First 5 frequencies of the structure is  0.9375, 3.7501, 8.4378,
% 15.0006,  23.4384 (Force cut offwas 20 Hz)

% experimentally obtained frequencies from FFT (0.9, 3.7, 8.45, 14.85 Hz)


%% Undamaged Displacement Response (Analytical)

% load VertDispResp.mat
% Input = VertDispResp;

% load VertDispRespDamaged.mat
% Input = VertDispRespDamaged;

% load ReconstructedSS2_DL.mat
% Input=X_Reconstructed;

load ReconstructedSS_Disp_Damaged_DL.mat
Input=X_Reconstructed;

SomePointResponse = Input(:, 401);
fs = 1000;
[f, P1] = DJ_FFT(SomePointResponse, fs);

plot(f, P1);
xlim([0 25])

% f_expt = [0.9, 3.7, 8.45, 14.85];  % for analytical healthy/same for reconstruction healthy
f_expt = [0.9, 3.7, 8.3, 14.85]; % for analytical damaged/ same for reconstruction damaged


%% FDD (consuming a lot of time as power spectral density function has to be calculated in all of the spatial points)
% tic
% Input = VertDispResp;
% Fs = 1000;
% 
% [Frq,phi]=FDD(Input,Fs);
% toc

%% Trying TDD then (TDD successful and less time consuming)

fn = f_expt;
fnMin = fn-0.3;
fnMax = fn+0.3;
fs = 1000;
Az = Input';

tic
[phi, zeta, eta] = TDD(Az, fs, fn, fnMin, fnMax);
toc

figure;
for i=1:4
subplot(2,2,i);
plot(phi(i,:))
end

% save HealthyDispPhiAnalytical.mat phi zeta
% save DamagedDispPhiAnalytical.mat phi zeta
%

% save HealthyDispPhiReconstructed_DL.mat phi zeta
save DamagedDispPhiReconstructed_DL.mat phi zeta

