% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

load VertDispResp.mat

rng(1)

%%

L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;

load Case0_DL.mat
Binv = normc(D);

SensorNo=10;

q=randperm(Nel-1)+1;

K=SensorNo;

T_sense=SpatialFunction(q(1:K));

q_select=[1, q(1:K), Nel+1];

A=Binv(q_select,:);


%%

Scale=10^8; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

% WorkingWithAll=VertDispResp(:, 1:end)*Scale;

WorkingWithAll=VertDispResp(8001:10000, :)*Scale;  % validation data 8000 time step to the 10000 time step
% WorkingWithAll=VertDispResp(8001:8010, :)*Scale;

p=2;  % this designates the p-norm
TrueData= WorkingWithAll/Scale;
MainSignalNorm = vecnorm(TrueData', p, 2);

y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, q(1:K));

LambdaArray = [0.0001, 0.001, 0.005, 0.01, 0.05, 0.1, 1];

for j=1:numel(LambdaArray)

for i=1:size(WorkingWithAll,1)

    y=y_All(i,:)';

    lambda = LambdaArray(j);
%     lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
    % lambda=3; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);

%recovered signal in time domain
xprec=real(Binv*xp);

X_Reconstructed_unscaled(i,:)=xprec';
i

end

X_Reconstructed = X_Reconstructed_unscaled/Scale;



% figure
% for i=1:10
%     subplot(5,2,i)
%     plot(X_Reconstructed(i, :));
%     hold on; plot(TrueData(i, :));
% end

errorMat = TrueData-X_Reconstructed;


SignalAvgErr = vecnorm(errorMat',p,2);  % the last quantity of this formula  represents the dimension along the operation gonna happen


AvgError(j) = 1/(numel(SignalAvgErr)-2)*sum((SignalAvgErr(2:end-1, 1))./(MainSignalNorm(2:end-1, 1)))*100;

clearvars X_Reconstructed X_Reconstructed_unscaled errorMat SignalAvgErr

end

figure
semilogx(LambdaArray, AvgError)

save ValidationTuning.mat LambdaArray AvgError
