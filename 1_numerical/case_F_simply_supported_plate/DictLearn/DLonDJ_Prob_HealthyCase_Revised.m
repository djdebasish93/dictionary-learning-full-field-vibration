% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

tic

addpath(genpath('DL'));

%%

ConstrainedDOFs = [1:31, 32:31:590, 62:31:620, 621:651];
MainIndex= reshape(1:651, [31 21]);
NewMainIndex = MainIndex(2:end-1, 2:end-1);
NewMainIndexLong = NewMainIndex(:);

load VertDispResp.mat


NewVertDispResp=zeros(size(VertDispResp, 1), 651);
NewVertDispResp(:, NewMainIndexLong) = VertDispResp;
% Input = NewVertDispResp;

%%

Y_full = NewVertDispResp'*10^6;

% Y = Y_full(1:2:end, 1:5000);
% Y = Y_full(:, 1:5000);

RandNos = randperm(10000);
Y = Y_full(:, RandNos(1:5000));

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
n = 1000;        % number of atoms in the dictionary (frequency points)
s = 16;          % sparsity constraint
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
  D0 = normc(Y(:, randperm(N,n)));  % random signals  (CASE 1 onwards)

  [D, X, errsr] = DL(Y, D0, s, iters, str2func(update), params, 'replatom', replatom);

Y_check=D*X;

toc

figure
plot(errsr)


% figure
% for i=1:size(Y,2)
%     plot(Y(:,i)); hold on
%     plot(Y_check(:,i));
%     pause
%     clf
% end

%%

% Case 0: learning from random 5000 signal among first 10000 signals, atom number n=500, sparsity constant s = 8, iters = 50,
% update = 'aksvd', replatom = 'random', Dictionary Element Initialization = random signals
% Time consumed = 130 sec, Final error = [1.03479841535242e-06],
% Comment: 
save Case0_DL_SS_Plate_Healthy_Disp.mat D X errsr Y s iters update replatom







%% All previous trials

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

