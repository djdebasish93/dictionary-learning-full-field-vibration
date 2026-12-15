% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all
load DLTuningMat_Advanced.mat 

% s is the sparsity level
% nv is the Number of columns in dictionary
% Nv number of training signals

figure(1)
for k=1:numel(Nv)
    subplot(3,3,k)
    plot(nv, errmin(:,:,k));
end
legend('s=4', 's=6','s=8','s=10','s=12')

[vv,loc] = min(errmin(:));
[ii,jj,kk] = ind2sub(size(errmin),loc)

%% For final plotting we are showing the k = 5 result

k = 5
figure;
% subplot(3,3,[1 2 4 5])
subplot(221)
plot(nv, errmin(:,:,k),  'linewidth', 3);
% legend('s=4', 's=6','s=8','s=10','s=12')
xlim([100 1000])
ylabel('Root Mean Square Error (RMSE)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of columns in dictionary','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'s=4', 's=6','s=8','s=10','s=12'},...
     'Location','northeast','Orientation', 'vertical','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman') 



