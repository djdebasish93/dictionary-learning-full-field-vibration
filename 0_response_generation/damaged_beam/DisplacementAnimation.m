% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% We need to make movie form this files

clc; clear; close all

load VertDispRespCracked.mat
Input1=VertDispRespCracked;

% Perfectly smooth and obviously reconstructable(Displacement GOOD)


% load VertAccResp.mat
% Input1=VertAccResp;
% 
% % Observation: If we plot the acceleration time history plot, only thing i
% % can see is a spike in the forcing function location: Most probably the
% % LASSO algorithm won't be able to reconstruct. 

% load VertVelResp.mat
% Input1=VertVelResp;
% Perfectly smooth and obviously reconstructable (Velocity GOOD)


% load VertDispRespDamaged.mat
% load VertDispRespDamaged2.mat

MaxVal=max(abs(Input1(:)));


figure
for i=1:size(Input1,1)
    i
    h1=plot(Input1(i,:), 'b'); hold on;
    xlim([0 1000]); ylim([-MaxVal MaxVal]); 
%     h2=plot(VertDispRespDamaged(i,:), 'r'); hold on;
%     h3=plot(VertDispRespDamaged2(i,:), 'k'); hold on;
    pause(0.1); 
    delete(h1); %delete(h2); delete(h3);
end

%% Animation all