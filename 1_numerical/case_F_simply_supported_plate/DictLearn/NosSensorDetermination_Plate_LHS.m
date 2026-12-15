% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load Case0_DL_SS_Plate_Healthy_Disp.mat
Binv = normc(D);

% s = svd(Binv);
s = svd(D);

SingularSquare = s.^2;

Cumu_SingularSquare = cumsum(SingularSquare);

NPI = Cumu_SingularSquare./Cumu_SingularSquare(end);

% plot(NPI)

Nos = 1:numel(s);

figure; 
subplot(221); semilogy(Nos, s,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([8 8], [10^-8 10^2], '--k', 'linewidth', 3)
xlim([0 30]); ylim([10^-8 10^2]);
ylabel('Singular Value (\sigma)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of Sensors','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
title('(a)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% 
% plot(x,y,'-s','MarkerSize',10,...
%     'MarkerEdgeColor','red',...
%     'MarkerFaceColor',[1 .6 .6])

subplot(222); semilogy(Nos, NPI,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([8 8], [0.7 1.05], '--k', 'linewidth', 3)
xlim([0 30]); ylim([0.7 1.05])
ylabel('Normalized Power Index (NPI)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of Sensors','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
title('(b)','fontsize',24,'fontweight','bold','FontName','Times New Roman')

ax2 = axes('Position',[.73 .63 .15 .15])
semilogy(Nos, NPI,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([8 8], [0.75 1.05], '--k', 'linewidth', 3)
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([6 10]); ylim([0.999 1.001])
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
