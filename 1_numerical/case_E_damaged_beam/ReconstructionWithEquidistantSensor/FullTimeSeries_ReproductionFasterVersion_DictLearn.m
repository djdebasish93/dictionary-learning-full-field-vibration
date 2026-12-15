% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all


%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

load VertDispRespDamaged.mat
Input = VertDispRespDamaged;

%%

L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;

load Case0_DL_SS_Damaged_Disp.mat
Binv = normc(D);
SensorNo=10;

% q=randperm(Nel-1)+1;
K=SensorNo;
% T_sense=SpatialFunction(q(1:K));
% q_select=[1, q(1:K), Nel+1];

q = 1:91:1001;
T_sense=SpatialFunction(q(2:end));
q_select=[1, q(2:end), Nel+1];

%creating measurement matrix
A=Binv(q_select,:);


%%

Scale=10^8; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

WorkingWithAll=Input(:, 1:end)*Scale;
y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, q(1:K));

for i=1:size(Input,1)

y=y_All(i,:)';

lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);

%recovered signal in time domain
xprec=real(Binv*xp);

X_Reconstructed_unscaled(i,:)=xprec';
i

end

X_Reconstructed = X_Reconstructed_unscaled/Scale;

save ReconstructedSS_Disp_Damaged_DL.mat X_Reconstructed q_select SpatialFunction T_sense Y_sense_All

