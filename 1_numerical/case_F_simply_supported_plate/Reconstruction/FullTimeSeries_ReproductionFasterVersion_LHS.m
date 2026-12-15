% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all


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


%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% % load VertDispResp_noise.mat
% 
% load VertDispRespDamaged.mat
% Input = VertDispRespDamaged;
% 
% 
% % for this beam first few omega's are 5.8909  23.5629 53.0164 94.2513 147.2677 rad/sec
% Real_omega=[5.8909  23.5629 53.0164 94.2513 147.2677];
% 
% % L=50; % total length of the beam is 10 m
% mb=7860;        %density of material(steel) in kg/m^3
% % ( Considering the simplest case that the whole beam is having the same area and same material)
% width=0.5; % in m
% height=1; % in m
% 
% I=1/12*width*height^3;         %moment of inertia in m^4
% Ar=width*height;                             %area in m^2
% E=2.1*10^11;                %young's modulus in N/m^2
% 
% Real_beta=sqrt(sqrt(mb*Ar/E/I)*Real_omega)
% 
% %%
% 
% L=50; % total length of the beam is 10 m
% Nel=1000; % say the number of elements in the finite element modelling
% h=L/Nel;        %length of each element in meter
% SpatialFunction=0:h:L;
% SpatialFunction2=SpatialFunction(1:end);
% % SpatialFunction2=SpatialFunction;
% 
% SpatialFreq_Low=0.001; 
% SpatialFreq_High=0.35;   % selected from the range of beta parameter
% % n=1000;
% % SpatialFreq_Array=linspace(SpatialFreq_Low, SpatialFreq_High, n);
% 
% SpatialFreq_Array=SpatialFreq_Low:0.001:SpatialFreq_High;
% 
% Binv_pre=kron(SpatialFunction2', SpatialFreq_Array);
% % Binv=sin(2*pi*Binv_pre);
% Binv1=sin(Binv_pre);
% Binv2=cos(Binv_pre);
% Binv3=sinh(Binv_pre);
% Binv4=cosh(Binv_pre);
% 
% BinvX=[Binv1, Binv2, Binv3, Binv4];
% Binv=normc(BinvX);
% 
% % Binv=[Binv1, Binv2];
% 
% % SensorNo=999;
% 
% SensorNo=10;
% 
% 
% 
% % SensorSpacing=25;
% % q=1:9:(Nel-1)
% 
% % StartFrom=ceil(((Nel-2)-floor((Nel-2)/SensorSpacing)*SensorSpacing)/2)+1;
% % q=StartFrom:SensorSpacing:(Nel-1);
% 
% 
% q=randperm(Nel-1)+1;
% 
% 
% K=SensorNo;
% 
% T_sense=SpatialFunction(q(1:K));
% 
% q_select=[1, q(1:K), Nel+1];
% 
% 
%  
% %Number of random observations to take
% % K=256;
% % K=25;
% % K=numel(q);
% 
% % SpatialFunction2_K=SpatialFunction2(q(1:K));
% 
% % A_pre=kron(SpatialFunction2_K', SpatialFreq_Array);
% % A=sin(2*pi*A_pre);
% 
% %creating measurement matrix
% % A=Binv(q(1:K),:);
% A=Binv(q_select,:);



%%

% SensorNo = 20;
% 
% 
% q = NewMainIndexLong(randperm(numel(NewMainIndexLong)));
% 
% K=SensorNo;
% % T_sense=SpatialFunction(q(1:K));
% q_select=[q(1:K)', ConstrainedDOFs];

WorkingWithMat = NewMainIndex(4:end-2, 3:end-1);

SenseVals = [];
for i=1:4
    for j=1:2
        block = WorkingWithMat(6*(i-1)+1:6*i, 8*(j-1)+1:8*j);
        blockNew = block(:);
        randomIndex = randi(length(blockNew), 1);
        NewVal = blockNew(randomIndex);
        SenseVals = [NewVal; SenseVals];
    end
end

q_select=[SenseVals', ConstrainedDOFs];


ActualSensorLoc = setdiff(q_select, ConstrainedDOFs);


L = 3; W = 2; nx = 31; ny = 21;
figure;
subplot(3,3,[1 2 4 5])
[node_matrix] = PlatePlotFunc(L, W, nx, ny);
hold on
scatter(node_matrix(ActualSensorLoc, 1) , node_matrix(ActualSensorLoc, 2), 100,'MarkerEdgeColor','k','MarkerFaceColor','r')
axis equal
xlim([-0.1 3.1])
ylim([-0.1 2.1])


return


%%



A=Binv(q_select,:);



%%

Scale=10^6; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

WorkingWithAll=Input(10001:end, 1:end)*Scale;
y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, SenseVals);

% for i=1:3000
for i=1:size(WorkingWithAll,1)



% WorkingWith=VertDispResp(i, 1:end)*Scale;



% y=(WorkingWith(q_select))';

y=y_All(i,:)';


% Y_sense=WorkingWith( q(1:K));


% lambda=0.08; 

lambda=0.1; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
% lambda=15; 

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
save Reconstructed_SS_Plate_Healthy_Disp_NoNoise_DL_LHS.mat X_Reconstructed q_select Y_sense_All

