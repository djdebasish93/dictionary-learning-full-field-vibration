% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% Analytical

% load HealthyDispPhiAnalytical.mat
% AnalyticalHealthyPhi = phi;
% 
% load DamagedDispPhiAnalytical.mat
% AnalyticalDamagedPhi = phi;
% 
% figure;
% for i=1:4
% subplot(2,2,i);
% plot(AnalyticalHealthyPhi(i,:)); hold on
% plot(AnalyticalDamagedPhi(i,:));
% % plot(ReconstructedHealthyPhi(i, :), '--'); hold on
% % plot(ReconstructedDamagedPhi(i, :), '--');
% end
% 
% 
% [AnalyticalHealthyPhiCurvature] = CurvaturePhi_Beam(AnalyticalHealthyPhi);
% [AnalyticalDamagedPhiCurvature] = CurvaturePhi_Beam(AnalyticalDamagedPhi);
% 
% AbsoluteCurvatureDiff_Analytical = abs(AnalyticalHealthyPhiCurvature-AnalyticalDamagedPhiCurvature);
% 
% figure;
% for i=1:4
% subplot(2,2,i);
% plot(AnalyticalHealthyPhiCurvature(i,:)); hold on
% plot(AnalyticalDamagedPhiCurvature(i,:)); 
% end
% 
% figure
% for i=1:4
% subplot(2,2,i);
% plot(AbsoluteCurvatureDiff_Analytical(i,:)); 
% end


%% Reconstructed

load HealthyDispPhiReconstructed_DL.mat
% load HealthyDispPhiAnalytical.mat
ReconstructedHealthyPhi = phi;

load DamagedDispPhiReconstructed_DL.mat
% load DamagedDispPhiAnalytical.mat
ReconstructedDamagedPhi = phi;

figure;
for i=1:4
subplot(2,2,i);
% plot(AnalyticalHealthyPhi(i,:)); hold on
% plot(AnalyticalDamagedPhi(i,:)); hold on
plot(ReconstructedHealthyPhi(i, :), '--'); hold on
plot(ReconstructedDamagedPhi(i, :), '--');
end

% figure
% for i=1:4
% subplot(2,2,i);
% % % plot(AnalyticalHealthyPhi(i,:)); hold on
% plot(AnalyticalDamagedPhi(i,:)); hold on
% % plot(ReconstructedHealthyPhi(i, :), '--'); hold on
% plot(ReconstructedDamagedPhi(i, :), '--');
% end

[ReconstructedHealthyPhiCurvature] = CurvaturePhi_Beam(ReconstructedHealthyPhi);
[ReconstructedDamagedPhiCurvature] = CurvaturePhi_Beam(ReconstructedDamagedPhi);

AbsoluteCurvatureDiff_Reconstructed = abs(ReconstructedHealthyPhiCurvature-ReconstructedDamagedPhiCurvature);

figure;
for i=1:4
subplot(2,2,i);
plot(ReconstructedHealthyPhiCurvature(i,:)); hold on
plot(ReconstructedDamagedPhiCurvature(i,:)); 
end

figure
for i=1:4
subplot(2,2,i);
% plot(AbsoluteCurvatureDiff_Reconstructed(i,:)); 
plot(AbsoluteCurvatureDiff_Reconstructed(i, 2:end-2)); 
end


L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;

figure
subplot(221);
plot(SpatialFunction, AbsoluteCurvatureDiff_Reconstructed(1, :), 'b', 'linewidth', 2);
ylabel('Curvature Difference','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
title('Mode 1','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylim([0 0.0015])

subplot(222);
plot(SpatialFunction, AbsoluteCurvatureDiff_Reconstructed(2, :), 'b', 'linewidth', 2);
% ylabel('Curvature Difference','fontsize',20,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from Left (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
title('Mode 2','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylim([0 0.035])

subplot(223);
plot(SpatialFunction, AbsoluteCurvatureDiff_Reconstructed(3, :), 'b', 'linewidth', 2);
ylabel('Curvature Difference','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Location from Left (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
title('Mode 3','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylim([0 0.015])

subplot(224);
plot(SpatialFunction, AbsoluteCurvatureDiff_Reconstructed(4, :), 'b', 'linewidth', 2);
% ylabel('Curvature Difference','fontsize',20,'fontweight','bold','FontName','Times New Roman')
xlabel('Location from Left (m)','fontsize',20,'fontweight','bold','FontName','Times New Roman')
title('Mode 4','fontsize',20,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylim([0 0.012])