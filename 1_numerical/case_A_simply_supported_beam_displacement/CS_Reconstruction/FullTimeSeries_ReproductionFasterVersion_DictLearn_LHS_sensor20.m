% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all


%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispResp_noise.mat

load VertDispResp.mat

% for this beam first few omega's are 5.8909  23.5629 53.0164 94.2513 147.2677 rad/sec
Real_omega=[5.8909  23.5629 53.0164 94.2513 147.2677];

% L=50; % total length of the beam is 10 m
mb=7860;        %density of material(steel) in kg/m^3
% ( Considering the simplest case that the whole beam is having the same area and same material)
width=0.5; % in m
height=1; % in m

I=1/12*width*height^3;         %moment of inertia in m^4
Ar=width*height;                             %area in m^2
E=2.1*10^11;                %young's modulus in N/m^2

Real_beta=sqrt(sqrt(mb*Ar/E/I)*Real_omega)

%%

L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;


% SpatialFunction2=SpatialFunction(1:end);
% % SpatialFunction2=SpatialFunction;
% 
% SpatialFreq_Low=0.001; 
% SpatialFreq_High=0.3;   % selected from the range of beta parameter
% % n=1000;
% % SpatialFreq_Array=linspace(SpatialFreq_Low, SpatialFreq_High, n);
% 
% SpatialFreq_Array=SpatialFreq_Low:0.001:SpatialFreq_High;
% 
% Binv_pre=kron(SpatialFunction2', SpatialFreq_Array);
% % Binv=sin(2*pi*Binv_pre);
% Binv=sin(Binv_pre);
% 
% % SensorNo=999;

load Case0_DL.mat
Binv = normc(D);

SensorNo=4;

LHS = lhsdesign(SensorNo, 1);

% SensorLocIndex = floor(LHS*Nel);
SensorLocIndex = floor(LHS*960)+20;

% SensorSpacing=25;
% q=1:9:(Nel-1)

% StartFrom=ceil(((Nel-2)-floor((Nel-2)/SensorSpacing)*SensorSpacing)/2)+1;
% q=StartFrom:SensorSpacing:(Nel-1);


% q=randperm(Nel-1)+1;


% Used_q = q(1:SensorNo);
 Used_q = SensorLocIndex';

T_sense=SpatialFunction(Used_q);

q_select=[1, Used_q, Nel+1];

 
%Number of random observations to take
% K=256;
% K=25;
% K=numel(q);

% SpatialFunction2_K=SpatialFunction2(q(1:K));

% A_pre=kron(SpatialFunction2_K', SpatialFreq_Array);
% A=sin(2*pi*A_pre);

%creating measurement matrix
% A=Binv(q(1:K),:);
A=Binv(q_select,:);


%%

Scale=10^8; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

WorkingWithAll=VertDispResp(10001:20000, 1:end)*Scale;
y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, Used_q);

% for i=1:3000
for i=1:size(WorkingWithAll,1)



% WorkingWith=VertDispResp(i, 1:end)*Scale;



% y=(WorkingWith(q_select))';

y=y_All(i,:)';


% Y_sense=WorkingWith( q(1:K));


% lambda=0.08; 

lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
% lambda=3; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);



% [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);

% figure
% stem(xp); %hold on; plot(x_original)


%recovered signal in time domain
xprec=real(Binv*xp);
% xprec_pre=real(Binv*xp);
% xprec=xprec_pre*y_std+y_mean;


X_Reconstructed_unscaled(i,:)=xprec';
i




% figure(5)
% clf
% % subplot(2,2,1); 
% h1=plot(SpatialFunction, WorkingWith/Scale , 'b', 'LineWidth', 2); hold on;    % exact function
% scatter(T_sense, Y_sense/Scale, 100, 'filled' , 'k'); hold on;
% h2=plot(SpatialFunction, xprec/Scale ,'--r', 'LineWidth', 2);    % estimated values
% hold on
% % pause
% % delete(h1);
% % delete(h2)



% clearvars WorkingWith y Y_sense xp xprec
end

X_Reconstructed = X_Reconstructed_unscaled/Scale;

% save ReconstructedSS.mat X_Reconstructed q_select
% save ReconstructedSS_DL_LHS_sensor20.mat X_Reconstructed q_select SpatialFunction T_sense Y_sense_All

% save ReconstructedSS_DL_LHS_sensor5.mat X_Reconstructed q_select SpatialFunction T_sense Y_sense_All

save ReconstructedSS_DL_LHS_sensor4.mat X_Reconstructed q_select SpatialFunction T_sense Y_sense_All


% 
% figure
% plot(WorkingWith);
% hold on
% plot(xprec)
% 
% figure(5)
% subplot(2,2,1); plot(SpatialFunction, WorkingWith/10^8 , 'b', 'LineWidth', 2); hold on;    % exact function
% scatter(T_sense, Y_sense/10^8, 100, 'filled' , 'k'); hold on;
% plot(SpatialFunction, xprec/10^8 ,'--r', 'LineWidth', 2);    % estimated values
% set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 ); xlim([0 50])
% % xlabel('Distance from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Displacement at 2 sec (m)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% legend({'Original', 'Random Sampled', 'Reconstructed'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
% title('(a) Reconstruction using random sampling', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(222); stem(xp ,'b', 'LineWidth', 1); 
% xlim([-1 301])
% % xlabel('Basis','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('(b) Sparse Solution', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
%  
 
 %%
%  
%  % % load VertDispResp_Vanilla.mat
% % load VertDispResp_Vanilla_Random.mat
% 
% % Reconstructed=zeros(size(VertDispResp));
% 
% % WorkingWith=VertDispResp(2000, 1:end)*10^8;
% WorkingWith=VertDispResp_noise(4000, 1:end)*10^8;
% % WorkingWith=VertDispResp_noise(4000, 1:end)*10^8;
% 
% % WorkingWith=VertDispResp_noise(200, 1:end);
% 
%  %taking random time measurements
% % y=(WorkingWith(q(1:K)))';
% 
% y=(WorkingWith(q_select))';
% 
% Y_sense=WorkingWith( q(1:K));
% 
% % y_pre=x(q(1:K));
% 
% % y_mean=mean(y_pre);
% % y_std=std(y_pre);
% % 
% % y=(y_pre-y_mean)/y_std;
% 
% 
% 
% 
% 
% % figure; plot(y);
% % figure; plot(WorkingWith)
% 
% lambda=0.08; 
% % lambda=100; 
% 
% 
% rel_tol=0.01;     % study the variation in lambda
% [xp, status]=l1_ls(A, y, lambda, rel_tol);
% 
% 
% 
% % [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);
% 
% % figure
% % stem(xp); %hold on; plot(x_original)
% 
% 
% %recovered signal in time domain
% xprec=real(Binv*xp);
% % xprec_pre=real(Binv*xp);
% 
% % xprec=xprec_pre*y_std+y_mean;
% 
% % figure
% % plot(WorkingWith);
% % hold on
% % plot(xprec)
% 
% figure(5)
% subplot(2,2,3); plot(SpatialFunction, WorkingWith/10^8 , 'b', 'LineWidth', 2); hold on; scatter(T_sense, Y_sense/10^8, 100, 'filled' , 'k'); hold on; plot(SpatialFunction, xprec/10^8 ,'--r', 'LineWidth', 2); 
% set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 ); xlim([0 50])
% xlabel('Distance from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Displacement at 4 sec (m)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % legend({'Original', 'Random Sampled', 'Reconstructed'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
% % title('(a) Reconstruction using random sampling', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(224); stem(xp ,'b', 'LineWidth', 1); 
% xlim([-1 301])
% xlabel('Basis','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% %  title('(b) Sparse Solution', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
