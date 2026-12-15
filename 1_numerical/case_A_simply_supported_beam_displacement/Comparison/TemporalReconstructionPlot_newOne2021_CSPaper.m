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

load ReconstructedSS2_DL.mat

ActualDispReconstructed=X_Reconstructed;

% figure
% plot(VertDispResp(2000, :));
% hold on
% plot(ActualDispReconstructed(2000,:))


% figure
% for i=1:9
%     subplot(3,3,i);
%     plot(VertDispResp(:,100*i));
%     hold on
%     plot(ActualDispReconstructed(:,100*i));
% end

AllLocation = 0:0.05:50;

% SensorLocWithSupports = sort(q_select);

%%

SensorLocNo = sort(q_select(2:end-1));
SensorLocFromLeftInM = (SensorLocNo-1)/1000*50

ResultLoc = [5 45];


% figure('units','normalized','outerposition',[0 0 1 1])
figure(1)
subplot(4,2,1); 
plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
hold on
scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
xlim([0 50]);
ylim([-0.2 0.2])
set(gca,'yticklabel',{[]})
xlabel('Location from left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(a)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Beam', 'Sensor'},...
     'Location','northeast','Orientation', 'horizontal','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman')  

% % figure('units','normalized','outerposition',[0 0 1 1])
% figure
% subplot(311); 
% plot([0 50], [0 0], 'Color','b', 'linewidth', 3)
% hold on
% scatter(SensorLocFromLeftInM, zeros(1, numel(SensorLocFromLeftInM)) , 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
% hold on
% scatter(ResultLoc, zeros(1, numel(ResultLoc)) , 100, 's', 'MarkerEdgeColor','m','MarkerFaceColor','k')
% xlim([0 50]);
% ylim([-0.2 0.2])
% xlabel('m','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Beam', 'Sensor', 'Sample Result'},...
%      'Location','northeast','Orientation', 'horizontal','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 
 %%
 
Duration = 20; % in seconds
dt = 0.001;
TimeSeries = 0:dt:Duration;

% % figure('units','normalized','outerposition',[0 0 1 1])
% figure
% subplot(221);
% plot(TimeSeries, VertDispResp(:,100), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, ActualDispReconstructed(:,100), 'r', 'linewidth', 1);
% ylabel('Disp (m) at 5 m from left','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% legend({'Actual', 'Reconstructed'},...
%      'Location','northeast','Orientation', 'horizontal','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
%  
%  subplot(222);
% plot(TimeSeries, VertDispResp(:,100), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, ActualDispReconstructed(:,100), 'r', 'linewidth', 1);
% % ylabel('Displacement (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% xlim([12 14])
% 
% 
% subplot(223);
% plot(TimeSeries, VertDispResp(:,900), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, ActualDispReconstructed(:,900), 'r', 'linewidth', 1);
% xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% ylabel('Disp (m) at 45 m from left','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % legend({'Actual', 'Reconstructed'},...
% %      'Location','northeast','Orientation', 'horizontal','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
% 
% subplot(224);
% plot(TimeSeries, VertDispResp(:,900), 'b', 'linewidth', 1);
% hold on
% plot(TimeSeries, ActualDispReconstructed(:,900), 'r', 'linewidth', 1);
% xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% % ylabel('Displacement (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% xlim([12 14])


%% 
% SampleResponseInstance = 1000:1000:20000;
% nodes=0:0.05:50;
% 
% VertDispRespSample = VertDispResp(SampleResponseInstance, :);
% ActualDispReconstructedSample = ActualDispReconstructed(SampleResponseInstance, :);
% 
% % ylimit = max(abs(VertDispRespSample(:)));
% 
% v = VideoWriter('PinPinReconstruction.avi');
% v.FrameRate = 1;
% open(v);
% 
% figure('units','normalized','outerposition',[0 0 1 1])
% for i=1:20
%     i
% % plot(nodes, VertDispResp(2000, :));
% % hold on
% % stem(nodes(SensorLocNo), VertDispResp(2000, SensorLocNo),  'Color','b', 'linewidth', 2); hold on
% % plot(nodes, ActualDispReconstructed(2000,:), 'Color','r', 'linewidth', 2)
% h1 = stem(nodes(SensorLocNo), VertDispRespSample(i, SensorLocNo),  'Color','b', 'linewidth', 2); hold on
% h2 = plot(nodes, ActualDispReconstructedSample(i,:), 'Color','r', 'linewidth', 2);
% ylim([-3e-6 3e-6])
%  xlim([0 50]); 
%  xlabel('Location from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
%  ylabel(['Displacement (m) at ' num2str(i) ' sec'],'fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
%  set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
%  
% %  pause
% 
%    frame = getframe(gcf);
%    writeVideo(v,frame);
% 
%  if i<20
% delete(h1); delete(h2); 
% end
% 
% end
% 
% close(v);
% 
% 
% 

%% This is for demonstrating how it works

% figure
% plot3(1*ones(1,10), 1:10, randn(1,10)); hold on
% plot3(2*ones(1,10), 1:10, randn(1,10)); hold on
% plot3(3*ones(1,10), 1:10, randn(1,10))

% % figure('units','normalized','outerposition',[0 0 1 1])
% figure
% subplot(3,3,[1 2 4 5])
% for i=1:numel(SensorLocFromLeftInM)
% plot3(SensorLocFromLeftInM(i)*ones(1, numel(TimeSeries)), TimeSeries, VertDispResp(:, SensorLocNo(i)),'b', 'linewidth', 2); hold on
% end
% % scatter3(SensorLocFromLeftInM, 1*ones(1, numel(SensorLocFromLeftInM)), VertDispResp(1001, SensorLocNo), 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
% xlim([0 50])
% zlim([-5e-6 5e-6])
% % ylim([12 14]); 
% ylim([0 2]); 
% xlabel('Location from left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% ylabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% zlabel('Displacement (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% v = [-5 -2 5];
% [caz,cel] = view(v)

% figure('units','normalized','outerposition',[0 0 1 1])
figure(1)
subplot(4,2,[2 4])
for i=1:numel(SensorLocFromLeftInM)
plot3(SensorLocFromLeftInM(i)*ones(1, numel(TimeSeries)), TimeSeries, VertDispResp(:, SensorLocNo(i))*10^6,'b', 'linewidth', 2); hold on
end
scatter3(SensorLocFromLeftInM, 1*ones(1, numel(SensorLocFromLeftInM)), VertDispResp(1001, SensorLocNo)*10^6, 60,'MarkerEdgeColor','k','MarkerFaceColor','r')
xlim([0 50])
zlim([-5 5])
% ylim([12 14]); 
ylim([0 2]); 
xlabel('Location from left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
ylabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
zlabel('Displacement (\times10^{-3} mm)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(b)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
v = [-5 -2 5];
[caz,cel] = view(v)

% figure('units','normalized','outerposition',[0 0 1 1])
figure(1)
subplot(4,2,[6 8])
for i=1:numel(SensorLocFromLeftInM)
plot3(SensorLocFromLeftInM(i)*ones(1, numel(TimeSeries)), TimeSeries, VertDispResp(:, SensorLocNo(i))*10^6,'b', 'linewidth', 2); hold on
end
scatter3(SensorLocFromLeftInM, 1*ones(1, numel(SensorLocFromLeftInM)), VertDispResp(1001, SensorLocNo)*10^6, 60,'MarkerEdgeColor','k','MarkerFaceColor','r'); hold on
plot3(AllLocation, 1*ones(1, numel(AllLocation)), VertDispResp(1001, :)*10^6,'r', 'linewidth', 2)
xlim([0 50])
zlim([-5 5])
% ylim([12 14]); 
ylim([0 2]); 
xlabel('Location from left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
ylabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
zlabel('Displacement (\times10^{-3} mm)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(d)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
v = [-5 -2 5];
[caz,cel] = view(v)

%%

selectedLocationIndex = 21:20:981;
selectedLocation = AllLocation(selectedLocationIndex);

% % figure('units','normalized','outerposition',[0 0 1 1])
% figure
% subplot(3,3,[1 2 4 5])
% for i=1:numel(selectedLocation)
% plot3(selectedLocation(i)*ones(1, numel(TimeSeries)), TimeSeries, VertDispResp(:, selectedLocationIndex(i)),'g', 'linewidth', 2); hold on
% end
% plot3(AllLocation, 1*ones(1, numel(AllLocation)), VertDispResp(1001, :),'r', 'linewidth', 4)
% xlim([0 50])
% zlim([-5e-6 5e-6])
% % ylim([12 14]); 
% ylim([0 2]); 
% xlabel('Location from left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% ylabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% zlabel('Displacement (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
% set(gca,'fontsize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% v = [-5 -2 5];
% [caz,cel] = view(v)

figure(1)
subplot(425)
plot(AllLocation, VertDispResp(1001, :)*10^6, 'r', 'linewidth', 3)
hold on
stem(SensorLocFromLeftInM, VertDispResp(1001, SensorLocNo)*10^6, 'b', 'linewidth', 3);
hold on
plot([0 50], [0 0], 'k', 'linewidth', 2)
xlim([0 50])
% ylim([-1e-6 1.5e-6])
ylim([-1.2 1.2])
xlabel('Location from left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
ylabel('Displacement (\times10^{-3} mm)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(c)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.005 .005] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'off','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)












