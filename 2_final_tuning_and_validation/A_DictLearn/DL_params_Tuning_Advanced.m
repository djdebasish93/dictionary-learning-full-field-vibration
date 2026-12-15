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


% Y_pre = Y_full(:, RandNos(1:5000)); % among that 8000 selecting randomly 5000 nos of the data
% 
% Y = normc(Y_pre);
% % NormY = vecnorm(Y_pre,2,1);
% % NormY_final = []
% 
% m = size(Y, 1);         % problem dimension (number of spatial points)
% N = size(Y, 2);       % number of training signals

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
Nv = 2000:1000:8000;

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





errmin = zeros(length(nv), length(sv));
savetime = zeros(length(nv), length(sv));

for k=1:length(Nv)
    
    Y_pre = Y_full(:, RandNos(1:Nv(k))); % among that 8000 selecting randomly 5000 nos of the data

    Y = normc(Y_pre);
    NormY = vecnorm(Y_pre,2,1);

    m = size(Y, 1);         % problem dimension (number of spatial points)
    N = size(Y, 2);       % number of training signals
    
    
for i = 1 : length(nv)
  for j = 1 : length(sv)
      
      [k i j]
    n = nv(i);
    s = sv(j);
%     D0 = normc(randn(m,n));
    D0 = normc(Y(:, randperm(N,n))); 
    
    tic
    [D, X, errs] = DL(Y, D0, s, iters, str2func(update), params, 'replatom', replatom);
     savetime(i,j,k) = toc;
    errmin(i,j, k) = min(errs);
%     errmin(i,j,:) = permute(errs, [1 3 2]);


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


  end
end

clearvars Y_pre Y N

end

% figure(10)
% plot(nv, errmin)
% legend('s=4', 's=6','s=8','s=10','s=12')
% 
% figure(2)
% plot(nv, savetime)
% legend('s=4', 's=6','s=8','s=10','s=12')

save DLTuningMat_Advanced_correct.mat nv sv Nv errmin savetime

% load DLTuningMat_Advanced.mat 

figure(1)
for k=1:numel(Nv)
    subplot(3,3,k)
    plot(nv, errmin(:,:,k));
end
legend('s=4', 's=6','s=8','s=10','s=12')

[vv,loc] = min(errmin(:));
[ii,jj,kk] = ind2sub(size(errmin),loc)

