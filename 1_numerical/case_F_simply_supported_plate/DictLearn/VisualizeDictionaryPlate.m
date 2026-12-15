% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load Case0_DL_SS_Plate_Healthy_Disp.mat


x = 0:0.1:3;
y = 0:0.1:2;
[X,Y] = meshgrid(x,y);

X_n = X';
Y_n = Y';

% i = 4000;
%     Z = reshape(NewVertDispResp(i, :)', [31 21]);
%     figure(1)
%     m=mesh(X_n, Y_n, Z)
% %     m=surf(X_n, Y_n, Z)
%     colormap default
%     colorbar
% %     view(2)

% for j=1:10
%     figure(j)
% for i=1:100
%     Z=reshape(D(:, i+(j-1)*100), [31 21 ]);
% subplot(10, 10, i)
% mesh(X_n, Y_n, Z)
% end
% end

for j=1
    figure(j)
for i=1:99
    Z=reshape(D(:, i+(j-1)*100), [31 21 ]);
subplot(10, 10, i)
mesh(X_n, Y_n, Z)
box on
set(gca,'xticklabel',{[]})
set(gca,'yticklabel',{[]})
set(gca,'zticklabel',{[]})
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'off','YGrid', 'off','LineWidth',2);
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

end
subplot(10, 10, 100)
plot3([0 1],[0 0], [0 0], 'b', 'linewidth', 3 ); hold on
plot3([0 0],[0 1], [0 0], 'r','linewidth', 3 ); hold on
plot3([0 0],[0 0], [0 1],  'k','linewidth', 3 );
axis off

text(1.01, 0, 0, 'X', 'FontName', 'Times New Roman', 'FontSize',  24)
text( 0, 0.99, 0.01, 'Y',  'FontName', 'Times New Roman','FontSize',  24)
text(0.02, 0,1.03,  'Z', 'FontName', 'Times New Roman', 'FontSize',  24)

end