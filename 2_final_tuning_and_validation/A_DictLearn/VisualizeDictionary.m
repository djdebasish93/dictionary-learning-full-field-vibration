% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

% load Dict_n500_s8_i50.mat
% Comment: most of the atoms are simply noises, some of them have sime meaningful structures

% load Case0_DL.mat
% Comment: nice meaningful structures in the atoms

% load Case0_Pre_DL.mat

% figure; for i=1:500; plot(D(:,i)); hold on; pause; clf; end


load CaseFinal_DL.mat

figure(1);

for j=1:3
    figure(j)
for i=1:100
subplot(10, 10, i)
plot(D(:, i+(j-1)*100))
end
end
