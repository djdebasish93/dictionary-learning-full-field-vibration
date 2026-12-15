% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all

Lx = 3; 
Ly = 2;

RealAlpha = pi/Lx*(1:10);
RealBeta = pi/Ly*(1:10);

%% Basis creation

% Nelx = 30; % say the number of elements in the finite element modelling
% hx = Lx/Nelx;        %length of each element in meter
% SpatialFunction_x = 0:hx:Lx;
% 
% Nely = 20; % say the number of elements in the finite element modelling
% hy = Ly/Nely;        %length of each element in meter
% SpatialFunction_y = 0:hy:Ly;
% 
% % SpatialFunction2 = SpatialFunction_x(1:end);
% % SpatialFunction2=SpatialFunction;
% 
% SpatialFreq_Low_x=0.1; 
% SpatialFreq_High_x=7;   % using first 6 modes
% SpatialFreq_Array_x=SpatialFreq_Low_x:0.1:SpatialFreq_High_x;
% 
% SpatialFreq_Low_y=0.1; 
% SpatialFreq_High_y=10;   % using first 6 modes
% SpatialFreq_Array_y=SpatialFreq_Low_y:0.1:SpatialFreq_High_y;
% 
% SpatialFunction_x_All = repelem(SpatialFunction_x, numel(SpatialFunction_y));
% SpatialFunction_y_All = repmat(SpatialFunction_y, [1, numel(SpatialFunction_x)]);
% 
% SpatialFreq_Array_x_All = repelem(SpatialFreq_Array_x, numel(SpatialFreq_Array_y));
% SpatialFreq_Array_y_All = repmat(SpatialFreq_Array_y, [1, numel(SpatialFreq_Array_x)]);
% 
% AlphaX = kron(SpatialFunction_x_All', SpatialFreq_Array_x_All);
% BetaY = kron(SpatialFunction_y_All', SpatialFreq_Array_y_All);
% 
% 
% Binv = [cos(AlphaX-BetaY), cos(AlphaX+BetaY)];

%%

% load Basis_flat_final.mat
% Binv = normc(Basis_flat_final);

load Case0_DL_SS_Plate_Healthy_Disp.mat
Binv = normc(D);


ConstrainedDOFs = [1:31, 32:31:590, 62:31:620, 621:651];

MainIndex= reshape(1:651, [31 21]);
NewMainIndex = MainIndex(2:end-1, 2:end-1);
NewMainIndexLong = NewMainIndex(:);

load VertDispResp.mat


NewVertDispResp=zeros(size(VertDispResp, 1), 651);

NewVertDispResp(:, NewMainIndexLong) = VertDispResp;
Input = NewVertDispResp;

%%
% SensorNo = 20;
SensorNo = 8;


q = NewMainIndexLong(randperm(numel(NewMainIndexLong)));

K=SensorNo;
% T_sense=SpatialFunction(q(1:K));
q_select=[q(1:K)', ConstrainedDOFs];

A=Binv(q_select,:);
Scaling = 10^6;
WorkingWith=Input(8000, 1:end)*Scaling;


y=(WorkingWith(q_select))';
Y_sense=WorkingWith( q(1:K));


figure(1); stem(q_select, y); hold on; plot([0 651], [0 0]); hold on; plot(WorkingWith)



%%


% lambda=0.001; 

% lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
lambda=0.1; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);



% [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);

figure
stem(xp); %hold on; plot(x_original)


%recovered signal in time domain
xprec=real(Binv*xp);
% xprec_pre=real(Binv*xp);

% xprec=xprec_pre*y_std+y_mean;

figure
plot(WorkingWith);
hold on
plot(xprec)

% figure(5)
% subplot(2,2,1); plot(SpatialFunction, WorkingWith/Scaling , 'b', 'LineWidth', 2); hold on; scatter(T_sense, Y_sense/Scaling, 100, 'filled' , 'k'); hold on; plot(SpatialFunction, xprec/Scaling ,'--r', 'LineWidth', 2); 
% set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 ); xlim([0 50])
% % xlabel('Distance from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Displacement at 2 sec (m)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% legend({'Original', 'Random Sampled', 'Reconstructed'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
% title('(a) Reconstruction using random sampling', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(222); stem(xp ,'b', 'LineWidth', 1); 
% % xlim([-1 301])
% % xlabel('Basis','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('(b) Sparse Solution', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')




















% Binv_pre_x=kron(SpatialFunction_x', SpatialFreq_Array);
% Binv_x=sin(Binv_pre_x);
% 
% Binv_pre_y=kron(SpatialFunction_y', SpatialFreq_Array);
% Binv_y=sin(Binv_pre_y);




