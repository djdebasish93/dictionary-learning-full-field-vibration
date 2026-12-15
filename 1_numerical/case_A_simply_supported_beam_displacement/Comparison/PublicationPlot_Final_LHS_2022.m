% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% This code compares the DISPLACEMENT RESPONSE 
% for only the no noise case scenario only

clc; clear; close all

load VertDispResp.mat
load ReconstructedSS2_DL_LHS.mat
% load ReconstructedSS_DL_LHS_sensor5.mat

ActualDispReconstructed=X_Reconstructed;

MainInput = VertDispResp(10001:end-1, :);
Comparison = ActualDispReconstructed;

AllLocation = 0:0.05:50;

%% Location of sensors

SensorLocNo = sort(q_select(2:end-1));
SensorLocFromLeftInM = (SensorLocNo-1)/1000*50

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
 

%% Error calculation (row axis indicates time and column axis indicates space)


Duration = 10; % in seconds
dt = 0.001;
TimeSeries = (0:dt:Duration-dt)+10;


ErrorMat = MainInput-Comparison;

TemporalPts = size(ErrorMat, 1);   
SpatialPts = size(ErrorMat, 2);

VertDispResp_SpatialNorm = vecnorm(MainInput, 2, 1);

% first checking at which spatial points the error is worst

SpatialError = vecnorm(ErrorMat, 2, 1);  % it is the root mean square error
SpatialError_Avg = SpatialError/TemporalPts;  % this averaging is not intended




% [MaxVal, MaxLoc] = max(SpatialError_Avg);

SpatialError_perc = (SpatialError.^2)./mean(VertDispResp_SpatialNorm.^2)*100; % percentage reconstruction error based on the signal energy
SpatialError_perc(1)=0;
SpatialError_perc(end)=0;


%% small trial (March 2022)

% AvgEnergy = mean(VertDispResp_SpatialNorm.^2);
% SpatialError_perc = (SpatialError.^2)./AvgEnergy*100;
% SpatialError_perc(1)=0;
% SpatialError_perc(end)=0;



%%





% figure; bar(SpatialError_Avg) % this is making good sense, it's telling if the sensors are away the error will be more (but be careful with the random placement of sensors)
% figure; bar(SpatialError_perc) % it also does not make good sense, as in the supports the signal strength is small, that's why the percentage error seems to be large

% figure
% % subplot(211)
% % plot(AllLocation, SpatialError_Avg, 'b', 'linewidth', 2)
% % ylabel('Absolute Error (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% % % xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% % set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% % set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% 
% subplot(211)
% plot(AllLocation, SpatialError_perc,  'r', 'linewidth', 2)
% ylabel('Relative Error (%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left End (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylim([0 2])

TemporalError = vecnorm(ErrorMat, 2, 2); % it is the root mean square error
TemporalError_Avg = TemporalError/SpatialPts; % this averaging is not intended

% figure
% bar(TemporalError_Avg) % this error chart is not making any sense though


% total reconstruction error of the matrix (remember that this definition
% is different than what we used in the deep leanring project)

Norm2_Perc = norm(ErrorMat)/norm(MainInput)*100
NormFro_Perc = norm(ErrorMat, 'fro')/norm(MainInput, 'fro')*100
AvgError = mean(SpatialError_perc)

%% Publish

% NewResultLoc = AllLocation(MaxLoc);
% 
% figure
% subplot(311); 
% plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
% hold on
% scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
% hold on
% scatter(NewResultLoc, zeros(1, numel(NewResultLoc)) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
% xlim([0 50]);
% ylim([-0.2 0.2])
% xlabel('Location from left end (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Beam', 'Sensor', 'Sample Result'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
%  
%  
% 
% figure
% subplot(2,2,[1 2]);
% plot(TimeSeries, MainInput(:,MaxLoc), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Actual', 'Reconstructed'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
%  
%  subplot(223);
% plot(TimeSeries, MainInput(:,MaxLoc), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% xlim([5 8])
% 
%  subplot(224);
% plot(TimeSeries, MainInput(:,MaxLoc), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc), 'r', 'linewidth', 1);
% % ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% xlim([15 18])

%%

SpatialLocation10to40 = SpatialError_perc(101:900);
[MaxVal_Perc, MaxLoc_Perc_pre] = max(SpatialLocation10to40);
MaxLoc_Perc = MaxLoc_Perc_pre+100;
MaxVal_Perc

NewResultLoc = AllLocation(MaxLoc_Perc);


[MaxVal_Perc_End, MaxLoc_Perc_End] = max(SpatialError_perc);
NewResultLoc_End = AllLocation(MaxLoc_Perc_End);
MaxVal_Perc_End

% figure
% subplot(211)
% plot(AllLocation, SpatialError_Avg, 'b', 'linewidth', 2)
% ylabel('Absolute Error (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% % xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

SpatialError_perc(1) = NaN;
SpatialError_perc(end) = NaN;

figure
subplot(411)
scatter(NewResultLoc, zeros(1, numel(NewResultLoc)) , 200, 's', 'MarkerEdgeColor','k','MarkerFaceColor','g')
hold on
% scatter(NewResultLoc_End, zeros(1, numel(NewResultLoc_End)) , 200, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g')
% hold on
plot(AllLocation, SpatialError_perc,  'r', 'linewidth', 2)
set(gca,'xticklabel',{[]})
ylabel('(a) Relative Error (%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left End (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylim([0 0.04])
% legend({'Location 1', 'Location 2'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
legend({'Location 1'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  


% figure
subplot(412); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 100,'MarkerEdgeColor','k','MarkerFaceColor','r')
hold on
scatter(NewResultLoc, zeros(1, numel(NewResultLoc)) , 200, 's', 'MarkerEdgeColor','k','MarkerFaceColor','g')
% hold on
% scatter(NewResultLoc_End, zeros(1, numel(NewResultLoc_End)) , 200, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g')
xlim([0 50]);
ylim([-0.2 0.2])
set(gca,'yticklabel',{[]})
xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
ylabel('(b) Position of randomly placed sensors','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Beam', 'Sensor', 'Location 1', 'Location 2'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
legend({'Beam', 'Sensor', 'Location 1'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 

% figure
subplot(413);
plot(TimeSeries, MainInput(:,MaxLoc_Perc)*10^6, 'b', 'linewidth', 3);
hold on
plot(TimeSeries, Comparison(:,MaxLoc_Perc)*10^6, '--r', 'linewidth', 2);
ylabel('(c) Displacement (\times 10^{-3} mm) at Location 1','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca,'xticklabel',{[]})
ylim([-4 4])
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.005 .005] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Actual', 'Reconstructed'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 
% subplot(412);
% plot(TimeSeries, MainInput(:,MaxLoc_Perc_End)*10^6, 'b', 'linewidth', 3);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc_Perc_End)*10^6, '--r', 'linewidth', 2);
% ylabel('Displacement (\times 10^{-3} mm) at Location 2','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % legend({'Actual', 'Reconstructed'},...
% %      'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 
%  subplot(223);
% plot(TimeSeries, MainInput(:,MaxLoc_Perc), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc_Perc), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% xlim([5 8])
% 
%  subplot(224);
% plot(TimeSeries, MainInput(:,MaxLoc_Perc), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc_Perc), 'r', 'linewidth', 1);
% % ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% xlim([15 18])


%% Only for this problem (the percentage error seems little exaggerated)

% figure
% subplot(211)
% plot(AllLocation, SpatialError_Avg, 'b', 'linewidth', 2)
% ylabel('Absolute Error (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% % xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% 
% subplot(212)
% semilogy(AllLocation, SpatialError_perc,  'r', 'linewidth', 2)
% ylabel('Relative Error (%)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylim([0 2])