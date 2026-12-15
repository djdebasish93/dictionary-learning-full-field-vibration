% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

tic

addpath(genpath('DL'));

load VertDispResp.mat

% Y_full = VertDispResp'*10^6;
Y_full= VertDispResp';



% NormY = vecnorm(Y_full_pre,2,1); 
% % Y_full2 = Y_full_pre./NormY;
% Y_full = normc(Y_full_pre);



% Y = Y_full(1:2:end, 1:5000);

% Y = Y_full(:, 1:5000);

rng(1)

RandNos = randperm(8000);  % taking first 8000 data for training the dictionary
Y_pre = Y_full(:, RandNos(1:8000)); % among that 8000 selecting randomly 5000 nos of the data

Y = normc(Y_pre);
NormY = vecnorm(Y_pre,2,1);
% NormY_final = []

m = size(Y, 1);         % problem dimension (number of spatial points)
N = size(Y, 2);       % number of training signals

%% COMMON Features
% n = 500;        % number of atoms in the dictionary (frequency points)
% s = 8;          % sparsity constraint
% iters = 50;     % DL iterations
% 
% % Dictionary update routines (regularized versions are better, and among
% % the unregularized versions, 'nsgk', 'pnsgk' performs better than others
% 
% % updates = {'MOD', 'sgk', 'ksvd', 'aksvd', 'nsgk', 'paksvd', 'pnsgk'};
% % updates = {'ksvd', 'ksvd_reg', 'aksvd', 'aksvd_reg', 'simco', 'simco_reg'}; % for regularization purposes
% update = 'aksvd';    % dictionary update method
% 
% % Unused atoms replacement strategy ( 
% % repl = {'no', 'random', 'worst', 'zero'};
% % extra = {'', '', '', 'worstrep'};
% replatom = 'random'; % atom replacement strategy

%% Case 0
% n = 500;        % number of atoms in the dictionary (frequency points)
% s = 8;          % sparsity constraint

nv = 100:100:1000;        % number of atoms in the dictionary
sv = [4 6 8 10 12];   % sparsity constraint

% n = 600 gives higher error (it should give lower errors)
% s = 16 gives lower error (it should give lower errors - correctly done)


iters = 50;     % DL iterations
update = 'aksvd';    % dictionary update method
replatom = 'random'; % atom replacement strategy

%% Case 1 & 2
% n = 500;        % number of atoms in the dictionary (frequency points)
% s = 16;          % sparsity constraint
% iters = 100;     % DL iterations
% update = 'nsgk';    % dictionary update method
% replatom = 'worst'; % atom replacement strategy


%%

% here for the compressive sensing purpose i have used OMP, but LAOLS seems
% to be performing a little better than OMP. (But OMP is easy and well
% respected)

% Dictionary Learning
params = {};

% initialization of dictionary atoms (random signal seems to be more accurate)
%   D0 = normc(randn(m,n));   % random vectors   (CASE 0)
%   D0 = normc(Y(:, randperm(N,n)));  % random signals  (CASE 1 onwards)

errmin = zeros(length(nv), length(sv), 50);
savetime = zeros(length(nv), length(sv));

for i = 1 : length(nv)
  for j = 1 : length(sv)
      
      [i j]
    n = nv(i);
    s = sv(j);
%     D0 = normc(randn(m,n));
    D0 = normc(Y(:, randperm(N,n))); 
    
    tic
    [D, X, errs] = DL(Y, D0, s, iters, str2func(update), params, 'replatom', replatom);
    savetime(i,j) = toc;
%     errmin(i,j) = min(errs);
    errmin(i,j,:) = permute(errs, [1 3 2]);
  end
end

% figure(10)
% plot(nv, errmin)
% legend('s=4', 's=6','s=8','s=10','s=12')
% 
% figure(2)
% plot(nv, savetime)
% legend('s=4', 's=6','s=8','s=10','s=12')

% save DLTuningMat3_correct.mat nv sv savetime errmin

save DLTuningMat4_correct.mat nv sv savetime errmin



%   [D, X, errsr] = DL(Y, D0, s, iters, str2func(update), params, 'replatom', replatom);
% 
% Y_check=D*X;
% 
% toc
% 
% figure
% plot(errsr)
% 
% % errorMat = Y-Y_check;
% 
% Y_check_final = Y_check.*NormY;
% 
% errorMat = Y_pre-Y_check_final;
% 
% p=2;  % this designates the p-norm
% SignalAvgErr = vecnorm(errorMat,p,2);  % the last quantity of this formula  represents the dimension along the operation gonna happen
% MainSignalNorm = vecnorm(Y_pre, p, 2);
% 
% % XX= SignalAvgErr./MainSignalNorm;
% 
% AvgError = 1/(numel(SignalAvgErr)-2)*sum((SignalAvgErr(2:end-1, 1))./(MainSignalNorm(2:end-1, 1)))*100


%% Testing whether the error depends on the time series length or not

% for i=1:50
%     SignalAvgErrSample = vecnorm(errorMat(:, 1:i*100), p, 2); 
%     MainSignalNormSample = vecnorm(Y_pre(:, 1:i*100), p, 2);
%     AvgErrorSample(i) = 1/(numel(SignalAvgErrSample)-2)*sum((SignalAvgErrSample(2:end-1, 1))./(MainSignalNormSample(2:end-1, 1)))*100;
%     clearvars SignalAvgErrSample MainSignalNormSample
% end
% 
% figure; plot(AvgErrorSample)
    




%%

% figure;
% for i=1:5000
% h1=plot(Y_pre(:,i)); hold on;
% h2=plot(Y_check_final(:,i)); 
% pause;
% delete(h1);
% delete(h2);
% 
% end

%%
% figure
% for i=1:size(Y,2)
%     plot(Y(:,i)); hold on
%     plot(Y_check(:,i));
%     pause
%     clf
% end

% Case 00: learning from first ALL signals, atom number n=500, sparsity constant s = 8, iters = 50,
% update = 'aksvd', replatom = 'random', Dictionary Element Initialization = random vectors
% % save Dict_n500_s8_i50.mat D

% Case 0_pre: learning from random 5000 signal among first 10000 signals, atom number n=500, sparsity constant s = 8, iters = 50,
% update = 'aksvd', replatom = 'random', Dictionary Element Initialization = random vectors
% Time consumed = 97 sec, Final error = [0.00776466111319495],
% Comment: 
% % save Case0_Pre_DL.mat D X errsr Y s iters update replatom


% Case 0: learning from random 5000 signal among first 10000 signals, atom number n=500, sparsity constant s = 8, iters = 50,
% update = 'aksvd', replatom = 'random', Dictionary Element Initialization = random signals
% Time consumed = 130 sec, Final error = [1.03479841535242e-06],
% Comment: 
% % save Case0_DL.mat D X errsr Y s iters update replatom

% 
% Case 1:  learning from first 5000 signals, atom number n=500, sparsity constant s = 16, iters = 100,
% update = 'nsgk', replatom = 'worst', Dictionary Element Initialization = random signals
% Time consumed = 296 sec, Final error = [9.55164819713147e-07],
% Comment: it seems that this is doing pretty good job (but now instead of doing first 5000 signal, 
% how about doing randomly selected 5000 signals)
% save Case1_DL.mat D X errsr Y s iters update replatom

% Case 2:  learning from random 5000 signal among first 10000 signals, atom number n=500, sparsity constant s = 16, iters = 100,
% update = 'nsgk', replatom = 'worst', Dictionary Element Initialization = random signals
% Time consumed = 205 sec, Final error = [3.29273180323534e-06],
% Comment: 
% save Case2_DL.mat D X errsr Y s iters update replatom

