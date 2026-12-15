% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

sensorNos = [4, 5, 6, 10, 20];

avgErrPerc = [0.3166, 0.0086, 0.0051, 3.8151*10^(-4), 3.2854*10^(-4)];

% figure
% subplot(221); 
% semilogy(sensorNos, avgErrPerc, 'Color','b', 'linewidth', 3)
% xlim([3 21]);
% % ylim([-0.2 0.2])
% % set(gca,'yticklabel',{[]})
% xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)



figure
subplot(221)
loglog(sensorNos, avgErrPerc, '-s', 'linewidth', 3, 'MarkerSize',15, 'MarkerEdgeColor','k','MarkerFaceColor','r')
xlim([3 21]);
ylabel('Average Error (%)','fontsize',28,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of limited sensors','fontsize',28,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',28,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
text(5,5,'Optimal number of sensors' ,'fontsize',28,'fontweight','bold','FontName','Times New Roman')
xticks([4,5,6,10,20])
xticklabels({'4','5','6','10','20'})


