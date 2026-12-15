% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

% load Dict_n500_s8_i50.mat
% Comment: most of the atoms are simply noises, some of them have sime meaningful structures

% load Case0_DL_HH_Healthy_Disp.mat

load ExptDLTraining.mat

load BeamLocMeasured.mat

% Comment: nice meaningful structures in the atoms

% load Case0_Pre_DL.mat

% figure; for i=1:500; plot(D(:,i)); hold on; pause; clf; end

% figure(1);

% for j=1:5
%     figure(j)
% for i=1:100
% subplot(10, 10, i)
% plot(D(:, i+(j-1)*100))
% end
% end

% figure(11);

% Vector = 1:711;
Vector = 711:-1:1;

for j=1%:5
    figure(j+10)
for i=1:100
subplot(10, 10, i)
plot(D(:, i+(j-1)*100),Vector, 'b', 'linewidth', 2)
% axis equal

% if i<91
set(gca,'xticklabel',{[]})
% end
if rem(i, 10)~=1
set(gca,'yticklabel',{[]})
end
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'off','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
end
end
