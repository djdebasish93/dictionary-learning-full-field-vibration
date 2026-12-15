% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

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
% 
% q = NewMainIndexLong(randperm(numel(NewMainIndexLong)));


% LHS_Horz = (floor(lhsdesign(4, 2)*23)+3)';
% LHS_Vert = floor(lhsdesign(2, 4)*13)+3;
% 
% HorzIndex =  LHS_Horz(:);
% VertIndex = LHS_Vert(:);
% 
% Indices = [HorzIndex, VertIndex];
% 
% % for i=1:8
% %     SensorLocIndex(i) = NewMainIndex(VertIndex(i), HorzIndex(i));
% % end
% 
% SensorLocIndex_sort = sort(SensorLocIndex);

%% This is a bogus method, may need to write a generic code later, coded on 4th january 2021, only done for 8 sensors

WorkingWithMat = NewMainIndex(4:end-2, 3:end-1);

% SenseVals = [];
% for i=1:4
%     for j=1:2
%         block = WorkingWithMat(6*(i-1)+1:6*i, 8*(j-1)+1:8*j);
%         blockNew = block(:);
%         randomIndex = randi(length(blockNew), 1);
%         NewVal = blockNew(randomIndex);
%         SenseVals = [NewVal; SenseVals];
%     end
% end

SenseVals = (sort([468, 222, 540, 107, 455, 208, 524, 337]))';

% SampleMat = zeros(31, 21);
% 
% for i=1:8
% [row(i), col(i)] = find(MainIndex == SenseVals(i));
% SampleMat(row(i), col(i)) = 1;
% end
% 
% figure
% imagesc(SampleMat)

%%

q_select=[SenseVals', ConstrainedDOFs];

A=Binv(q_select,:);
Scaling = 10^6;
WorkingWith=Input(8000, 1:end)*Scaling;


y=(WorkingWith(q_select))';
% Y_sense=WorkingWith( q(1:K));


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
        






