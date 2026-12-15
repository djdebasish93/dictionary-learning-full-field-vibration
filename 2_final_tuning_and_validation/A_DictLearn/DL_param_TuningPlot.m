% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load DLTuningMat3_correct.mat 
errmin_plot = errmin(:,:,50);

% load DLTuningMat1.mat 
% errmin_plot = errmin;

figure(1)
% plot(nv, errmin_plot)
subplot(221)
semilogy(nv, errmin_plot)
legend('s=4', 's=6','s=8','s=10','s=12')

% figure(2)
subplot(222)
plot(nv, savetime)
legend('s=4', 's=6','s=8','s=10','s=12')

% (n = 300, s = 6) is the lowest error of all. so try using this



load DLTuningMat4_correct.mat 
errmin_plot = errmin(:,:,50);

% load DLTuningMat1.mat 
% errmin_plot = errmin;

% figure(3)
subplot(223)
% plot(nv, errmin_plot)
semilogy(nv, errmin_plot)
legend('s=4', 's=6','s=8','s=10','s=12')

% figure(4)
subplot(224)
plot(nv, savetime)
legend('s=4', 's=6','s=8','s=10','s=12')




%  load DLTuningMat_Advanced.mat 
% 
% figure(10)
% for k=1:numel(Nv)
%     subplot(3,3,k)
%     plot(nv, errmin(:,:,k));
% end
% legend('s=4', 's=6','s=8','s=10','s=12')
% 
% [vv,loc] = min(errmin(:));
% [ii,jj,kk] = ind2sub(size(errmin),loc)