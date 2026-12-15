% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load ValidationTuning.mat

figure
% subplot(3,3,[1 2 4 5])
subplot(331)
semilogx(LambdaArray, AvgError, '-s', 'linewidth', 3, 'MarkerSize',10, 'MarkerEdgeColor','k','MarkerFaceColor','r')
ylabel('Average Error (%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('\lambda','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)


% x = linspace(0,10,50);
% y = sin(x);
% plot(x,y,'-s','MarkerSize',10,...
%     'MarkerEdgeColor','red',...
%     'MarkerFaceColor',[1 .6 .6])