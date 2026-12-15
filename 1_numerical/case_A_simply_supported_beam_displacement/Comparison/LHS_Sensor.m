% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

X = lhsdesign(10,1);



AllLocation = 0:0.05:50;

%% Location of sensors

% SensorLocNo = sort(q_select(2:end-1));
% SensorLocFromLeftInM = (SensorLocNo-1)/1000*50

L = 50;

SensorLocFromLeftInM = X*L;

figure
subplot(411); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 100, 'MarkerEdgeColor','k','MarkerFaceColor','r')
xlim([0 50]);
ylim([-0.2 0.2])
set(gca,'yticklabel',{[]})
xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Beam', 'Sensor'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 
