% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load VertDispResp.mat
load Reconstructed_SS_Plate_Healthy_Disp_NoNoise_DL_LHS.mat

ActualDispReconstructed=X_Reconstructed;

%%

ConstrainedDOFs = [1:31, 32:31:590, 62:31:620, 621:651];
MainIndex= reshape(1:651, [31 21]);
NewMainIndex = MainIndex(2:end-1, 2:end-1);
NewMainIndexLong = NewMainIndex(:);

NewVertDispResp=zeros(size(VertDispResp, 1), 651);
NewVertDispResp(:, NewMainIndexLong) = VertDispResp;
% Input = NewVertDispResp;


%%

% Duration = 20; % in seconds
% dt = 0.001;
% TimeSeries = 0:dt:Duration;

Duration = 10; % in seconds
dt = 0.001;
TimeSeries = (0:dt:Duration)+10;

%%

MainInput = NewVertDispResp(10001:end, :);
Comparison = ActualDispReconstructed;

% SampleComparison = 66:65:650;
% 
% figure
% for i=1:9
%     subplot(3,3,i);
%     plot(MainInput(:, SampleComparison(i)));
%     hold on
%     plot(Comparison(:, SampleComparison(i)));
% end

%% Sensor location plot

ActualSensorLoc = setdiff(q_select, ConstrainedDOFs);


L = 3; W = 2; nx = 31; ny = 21;
figure(1)
subplot(221)
[node_matrix] = PlatePlotFunc(L, W, nx, ny);
hold on
scatter(node_matrix(ActualSensorLoc, 1) , node_matrix(ActualSensorLoc, 2), 100,'MarkerEdgeColor','k','MarkerFaceColor','r')
axis equal
xlim([-0.1 3.1])
ylim([-0.1 2.1])
title('(a) Sensor Location','fontsize',24,'fontweight','bold','FontName','Times New Roman')




%% Error calculation (row axis indicates time and column axis indicates space)

ErrorMat = MainInput-Comparison;

TemporalPts = size(ErrorMat, 1);   
SpatialPts = size(ErrorMat, 2);

VertDispResp_SpatialNorm = vecnorm(MainInput, 2, 1);

% first checking at which spatial points the error is worst

SpatialError = vecnorm(ErrorMat, 2, 1);  % it is the root mean square error
SpatialError_Avg = SpatialError/TemporalPts;  % this averaging is not intended

[MaxVal, MaxLoc] = max(SpatialError_Avg);

% SpatialError_perc = (SpatialError.^2)./mean(VertDispResp_SpatialNorm.^2)*100; % percentage reconstruction error based on the signal energy
SpatialError_perc = (SpatialError.^2)./sum(VertDispResp_SpatialNorm.^2)*100*551; % percentage reconstruction error based on the signal energy


% SpatialError_perc(1)=0;
% SpatialError_perc(end)=0;

SpatialError_Avg(ConstrainedDOFs) = zeros(1, numel(ConstrainedDOFs));
SpatialError_perc(ConstrainedDOFs) = zeros(1, numel(ConstrainedDOFs));
% ConstrainedDOFs

% figure; bar(SpatialError_Avg) % this is making good sense, it's telling if the sensors are away the error will be more (but be careful with the random placement of sensors)
% figure; bar(SpatialError_perc) % it also does not make good sense, as in the supports the signal strength is small, that's why the percentage error seems to be large

%%

x = 0:0.1:3;
y = 0:0.1:2;
[X,Y] = meshgrid(x,y);

X_n = X';
Y_n = Y';

Z1 = reshape(SpatialError_Avg', [31 21]);

% figure
% % m=mesh(X_n, Y_n, Z)
% % h=gca
% surf(X_n, Y_n, Z1)
% colormap default
% colorbar
% view(2)
% % set(h,'zscale','log')
% axis equal
% xlim([0 3])
% ylim([0 2])
% ylabel('Y (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('X (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% title('Absolute Error (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')

Z2 = reshape(SpatialError_perc', [31 21]);

figure(1)
% m=mesh(X_n, Y_n, Z)
subplot(222)
h =gca;
surf(X_n, Y_n, Z2)
colormap default
colorbar
view(2)
axis equal
xlim([0 3])
ylim([0 2])
set(h,'zscale','log')
set(gca,'ColorScale','log')
% set(gca,'yticklabel',{[]})
ylabel('Y (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('X (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
title('(b) Relative Error (%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')


TemporalError = vecnorm(ErrorMat, 2, 2); % it is the root mean square error
TemporalError_Avg = TemporalError/SpatialPts; % this averaging is not intended

% figure
% bar(TemporalError_Avg) % this error chart is not making any sense though


% total reconstruction error of the matrix (remember that this definition
% is different than what we used in the deep leanring project)

Norm2_Perc = norm(ErrorMat)/norm(MainInput)*100
NormFro_Perc = norm(ErrorMat, 'fro')/norm(MainInput, 'fro')*100

NonZeroNos = numel(nonzeros(SpatialError_perc))

AvgError = mean(nonzeros(SpatialError_perc))


%% Maximum absolute error location

% NewResultLoc = AllLocation(MaxLoc);

% figure
% [node_matrix] = PlatePlotFunc(L, W, nx, ny);
% hold on
% scatter(node_matrix(ActualSensorLoc, 1) , node_matrix(ActualSensorLoc, 2), 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
% hold on
% scatter(node_matrix(MaxLoc, 1) , node_matrix(MaxLoc, 2) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
% axis equal
% xlim([-0.1 3.1])
% ylim([-0.1 2.1])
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

%% Maximum relative error location

[MaxVal_Perc, MaxLoc_Perc] = max(SpatialError_perc);

% figure
% [node_matrix] = PlatePlotFunc(L, W, nx, ny);
% hold on
% scatter(node_matrix(ActualSensorLoc, 1) , node_matrix(ActualSensorLoc, 2), 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
% hold on
% scatter(node_matrix(MaxLoc_Perc, 1) , node_matrix(MaxLoc_Perc, 2) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
% axis equal
% xlim([-0.1 3.1])
% ylim([-0.1 2.1])
% 
% figure
% subplot(2,2,[1 2]);
% plot(TimeSeries, MainInput(:,MaxLoc_Perc), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc_Perc), 'r', 'linewidth', 1);
% ylabel('Displacement (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Actual', 'Reconstructed'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  
%  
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

%% Arbit location try

% ArbitLoc = 149;
% ArbitLoc = 33;
ArbitLoc = 160;


InterestingLocError = SpatialError_perc([MaxLoc, MaxLoc_Perc, ArbitLoc])



figure(1)
subplot(224)
scatter(node_matrix(ActualSensorLoc, 1) , node_matrix(ActualSensorLoc, 2), 100,'MarkerEdgeColor','k','MarkerFaceColor','r')
hold on
scatter(node_matrix(MaxLoc, 1) , node_matrix(MaxLoc, 2) , 200, 's', 'MarkerEdgeColor','k','MarkerFaceColor','g')
% hold on
% scatter(node_matrix(MaxLoc_Perc, 1) , node_matrix(MaxLoc_Perc, 2) , 200, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','c')
hold on
scatter(node_matrix(ArbitLoc, 1) , node_matrix(ArbitLoc, 2) , 200, 'p', 'MarkerEdgeColor','k','MarkerFaceColor','m')
hold on
[node_matrix] = PlatePlotFunc(L, W, nx, ny);
axis equal
% set(gca,'yticklabel',{[]})
xlim([-0.1 3.1])
ylim([-0.1 2.1])
% legend({'Sensor', 'Location 1', 'Location 2', 'Location 3', 'Plate Grid'},...
%      'Location','northeast','Orientation', 'vertical','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
%  title('(c) Location of large relative error','fontsize',24,'fontweight','bold','FontName','Times New Roman')
legend({'Sensor', 'Location 1', 'Location 2', 'Plate Grid'},...
     'Location','northeast','Orientation', 'vertical','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 title('(c) Location of large relative error','fontsize',24,'fontweight','bold','FontName','Times New Roman')
 
 
figure
subplot(411);
plot(TimeSeries, MainInput(:,MaxLoc)*10^3, 'b', 'linewidth', 3);
hold on
plot(TimeSeries, Comparison(:,MaxLoc)*10^3, '--r', 'linewidth', 2);
ylabel('Displacement (mm) at Location 1','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca,'xticklabel',{[]})
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.005 .005] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Actual', 'Reconstructed'},...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  

% subplot(412);
% plot(TimeSeries, MainInput(:,MaxLoc_Perc)*10^6, 'b', 'linewidth', 3);
% hold on
% plot(TimeSeries, Comparison(:,MaxLoc_Perc)*10^6, '--r', 'linewidth', 2);
% ylabel('Displacement (\times10^{-3} mm) at Location 2','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca,'xticklabel',{[]})
% % xlabel('Time (sec)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % legend({'Actual', 'Reconstructed'},...
% %      'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  

subplot(412);
plot(TimeSeries, MainInput(:,ArbitLoc)*10^3, 'b', 'linewidth', 3);
hold on
plot(TimeSeries, Comparison(:,ArbitLoc)*10^3, '--r', 'linewidth', 2);
ylabel('Displacement (mm) at Location 2','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.005 .005] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Actual', 'Reconstructed'},...
%      'Location','northeast','Orientation', 'horizontal','FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')  


