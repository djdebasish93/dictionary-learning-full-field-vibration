% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all


%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispRespFF2.mat

AcceptablePixels = 1:556;

load('ExptDataReadyForCSDL.mat')
% Input = EdgeHistoryPhysicalUnit';
Input_old = [EdgeHistoryPhysicalUnit; zeros(1, size(EdgeHistoryPhysicalUnit, 2))]';

Input = Input_old(:, AcceptablePixels);

% L=50; % total length of the beam is 10 m
% Nel=1000; % say the number of elements in the finite element modelling
% 
% h=L/Nel;        %length of each element in meter
% SpatialFunction=0:h:L;

SpatialFunction_old = [BeamLocMeasured', 0];
SpatialFunction = SpatialFunction_old(AcceptablePixels);


% load Case0_DL_HH_Healthy_Disp.mat
load ExptDLTraining2.mat

% figure; for i=1:500; plot(D(:,i)); hold on; pause; clf; end

D_new = D(AcceptablePixels, :);
Binv = normc(D_new);

SensorNo=5;

LHS = lhsdesign(SensorNo, 1);

% SensorLocIndex = floor(LHS*Nel);
SensorLocIndex = floor(LHS*491)+10;

% % random sensor location
% % q=randperm(Nel-1)+1;
% q = randperm(640);
% K=SensorNo;
% T_sense=SpatialFunction(q(1:K));
% % q_select=[1, q(1:K), Nel+1];
% q_select = [q(1:K), size(EdgeHistoryPhysicalUnit,1)+1];

Used_q = SensorLocIndex';
T_sense=SpatialFunction(Used_q);
q_select=[ Used_q];

%creating measurement matrix
A=Binv(q_select,:);

Scaling= 10^2;

%%

WorkingWith=Input(8000, 1:end)*Scaling;

y=(WorkingWith(q_select))';
Y_sense=WorkingWith(Used_q);

figure(1); stem(q_select, y); hold on; plot([0 25], [0 0]); hold on; plot(WorkingWith)

% lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
lambda=0.05; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);

figure; stem(xp); %hold on; plot(x_original)

%recovered signal in time domain
xprec=real(Binv*xp);
% xprec_pre=real(Binv*xp);

% xprec=xprec_pre*y_std+y_mean;

figure
plot(WorkingWith);
hold on
plot(xprec)

figure(5)
subplot(2,2,1); plot(SpatialFunction, WorkingWith/Scaling , 'b', 'LineWidth', 2); hold on; scatter(T_sense, Y_sense/Scaling, 100, 'filled' , 'k'); hold on;
plot(SpatialFunction, xprec/Scaling ,'--r', 'LineWidth', 2); 
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 ); xlim([0 21])
% xlabel('Distance from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Displacement at 2 sec (m)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
legend({'Original', 'Random Sampled', 'Reconstructed'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
title('(a) Reconstruction using random sampling', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')

subplot(222); stem(xp ,'b', 'LineWidth', 1); 
xlim([-1 301])
% xlabel('Basis','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(b) Sparse Solution', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
 
 
 