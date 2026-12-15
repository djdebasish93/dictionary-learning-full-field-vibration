% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load VertDispResp.mat

% In any simulation, the added measurment noise sequence are obtained as r% root mean square (RMS) zero mean Gaussian White Noise...
% with the percentage computed with respect to the RMS of the corresponding
% true response

Noise_percen=1;

NosSpaceSample = size(VertDispResp, 2);
NosTimeSample = size(VertDispResp, 1);

return

%% Noise adding in time direction

VertDispResp_noise = zeros(size(VertDispResp));

for i=1:NosSpaceSample
    i
    if i==1
        VertDispResp_noise(:, i) = VertDispResp(:, i);
    elseif i==NosSpaceSample
        VertDispResp_noise(:, i) = VertDispResp(:, i);
    else
        Noise_random = randn(NosTimeSample, 1);
        VertDispResp_noise(:, i) = VertDispResp(:, i) + (Noise_percen/100)*std(VertDispResp(:, i))*Noise_random/std(Noise_random);
    end
end

% save VertDispResp_noise.mat VertDispResp_noise

% save VertDispResp_noise_1perc.mat VertDispResp_noise

%% Noise adding in space direction

% VertDispResp_noise2 = zeros(size(VertDispResp));
% 
% for i=1:NosTimeSample
%     i
%     if i==1
%         VertDispResp_noise2(i, :) = VertDispResp(i, :);
%     elseif i==NosSpaceSample
%         VertDispResp_noise2(i, :) = VertDispResp(i, :);
%     else
%         Noise_random = randn(1, NosSpaceSample);
%         VertDispResp_noise2(i, :) = VertDispResp(i, :) + (Noise_percen/100)*std(VertDispResp(i, :))*Noise_random/std(Noise_random);
%     end
% end
% save VertDispResp_noise2.mat VertDispResp_noise2
