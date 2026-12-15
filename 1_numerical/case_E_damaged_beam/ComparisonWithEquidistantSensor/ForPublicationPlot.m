% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% This code compares the DISPLACEMENT RESPONSE 
% for only the no noise case scenario only


clc; clear; close all

load VertDispRespDamaged.mat
load ReconstructedSS_Disp_Damaged_DL.mat

ActualDispReconstructed=X_Reconstructed;

MainInput = VertDispRespDamaged;
Comparison = ActualDispReconstructed;

% figure
% plot(MainInput(2000, :));
% hold on
% plot(Comparison(2000,:))

figure
for i=1:9
    subplot(3,3,i);
    plot(MainInput(:,100*i));
    hold on
    plot(Comparison(:,100*i));
end

AllLocation = 0:0.05:50;

% SensorLocWithSupports = sort(q_select);

%%

SensorLocNo = sort(q_select(2:end-1));
SensorLocFromLeftInM = (SensorLocNo-1)/1000*50

ResultLoc = [5 45];


% figure('units','normalized','outerposition',[0 0 1 1])
figure
subplot(311); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
xlim([0 50]);
ylim([-0.2 0.2])
xlabel('Location from left end (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Beam', 'Sensor'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  

% figure('units','normalized','outerposition',[0 0 1 1])
figure
subplot(311); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
hold on
scatter(ResultLoc, zeros(1, numel(ResultLoc)) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
xlim([0 50]);
ylim([-0.2 0.2])
xlabel('Location from left end (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Beam', 'Sensor', 'Sample Result'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 
 %%
 
Duration = 20; % in seconds
dt = 0.001;
TimeSeries = 0:dt:Duration;

% figure('units','normalized','outerposition',[0 0 1 1])
figure
subplot(221);
plot(TimeSeries, MainInput(:,100), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,100), 'r', 'linewidth', 1);
ylabel('Disp (m) at 5 m from left','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Actual', 'Reconstructed'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 subplot(222);
plot(TimeSeries, MainInput(:,100), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,100), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
xlim([12 14])


subplot(223);
plot(TimeSeries, MainInput(:,900), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,900), 'r', 'linewidth', 1);
xlabel('Time (Sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
ylabel('Disp (m) at 45 m from left','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Actual', 'Reconstructed'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  

subplot(224);
plot(TimeSeries, MainInput(:,900), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,900), 'r', 'linewidth', 1);
xlabel('Time (Sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
xlim([12 14])


%% Error calculation (row axis indicates time and column axis indicates space)

ErrorMat = MainInput-Comparison;

TemporalPts = size(ErrorMat, 1);   
SpatialPts = size(ErrorMat, 2);

VertDispResp_SpatialNorm = vecnorm(MainInput, 2, 1);

% first checking at which spatial points the error is worst

SpatialError = vecnorm(ErrorMat, 2, 1);  % it is the root mean square error
SpatialError_Avg = SpatialError/TemporalPts;  % this averaging is not intended

[MaxVal, MaxLoc] = max(SpatialError_Avg);

SpatialError_perc = (SpatialError.^2)./(VertDispResp_SpatialNorm.^2)*100; % percentage reconstruction error based on the signal energy
SpatialError_perc(1)=0;
SpatialError_perc(end)=0;

figure; bar(SpatialError_Avg) % this is making good sense, it's telling if the sensors are away the error will be more (but be careful with the random placement of sensors)
figure; bar(SpatialError_perc) % it also does not make good sense, as in the supports the signal strength is small, that's why the percentage error seems to be large

figure
subplot(211)
plot(AllLocation, SpatialError_Avg, 'b', 'linewidth', 2)
ylabel('Absolute Error (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

subplot(212)
plot(AllLocation, SpatialError_perc,  'r', 'linewidth', 2)
ylabel('Relative Error (%)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylim([0 2])

TemporalError = vecnorm(ErrorMat, 2, 2); % it is the root mean square error
TemporalError_Avg = TemporalError/SpatialPts; % this averaging is not intended

figure
bar(TemporalError_Avg) % this error chart is not making any sense though


% total reconstruction error of the matrix (remember that this definition
% is different than what we used in the deep leanring project)

Norm2_Perc = norm(ErrorMat)/norm(MainInput)*100
NormFro_Perc = norm(ErrorMat, 'fro')/norm(MainInput, 'fro')*100

%% Publish

NewResultLoc = AllLocation(MaxLoc);

figure
subplot(311); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
hold on
scatter(NewResultLoc, zeros(1, numel(NewResultLoc)) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
xlim([0 50]);
ylim([-0.2 0.2])
xlabel('Location from left end (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Beam', 'Sensor', 'Sample Result'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 

figure
subplot(2,2,[1 2]);
plot(TimeSeries, MainInput(:,MaxLoc), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,MaxLoc), 'r', 'linewidth', 1);
ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Actual', 'Reconstructed'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 subplot(223);
plot(TimeSeries, MainInput(:,MaxLoc), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,MaxLoc), 'r', 'linewidth', 1);
ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
xlim([5 8])

 subplot(224);
plot(TimeSeries, MainInput(:,MaxLoc), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,MaxLoc), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
xlim([15 18])

%%


[MaxVal_Perc, MaxLoc_Perc] = max(SpatialError_perc);

NewResultLoc = AllLocation(MaxLoc_Perc);

figure
subplot(311); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
hold on
scatter(NewResultLoc, zeros(1, numel(NewResultLoc)) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
xlim([0 50]);
ylim([-0.2 0.2])
xlabel('Location from left end (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Beam', 'Sensor', 'Sample Result'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 

figure
subplot(2,2,[1 2]);
plot(TimeSeries, MainInput(:,MaxLoc_Perc), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,MaxLoc_Perc), 'r', 'linewidth', 1);
ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Actual', 'Reconstructed'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 subplot(223);
plot(TimeSeries, MainInput(:,MaxLoc_Perc), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,MaxLoc_Perc), 'r', 'linewidth', 1);
ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
xlim([5 8])

 subplot(224);
plot(TimeSeries, MainInput(:,MaxLoc_Perc), 'b', 'linewidth', 1);
hold on
plot(TimeSeries, Comparison(:,MaxLoc_Perc), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
xlim([15 18])


%% Only for this problem (the percentage error seems little exaggerated)

figure
subplot(211)
plot(AllLocation, SpatialError_Avg, 'b', 'linewidth', 2)
ylabel('Absolute Error (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

subplot(212)
semilogy(AllLocation, SpatialError_perc,  'r', 'linewidth', 2)
ylabel('Relative Error (%)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Location from Left End (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylim([0 2])