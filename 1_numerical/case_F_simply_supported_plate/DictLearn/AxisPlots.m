% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

figure
plot3([0 1],[0 0], [0 0], 'b', 'linewidth', 3 ); hold on
plot3([0 0],[0 1], [0 0], 'r','linewidth', 3 ); hold on
plot3([0 0],[0 0], [0 1],  'k','linewidth', 3 );
axis off

text(1.01, 0, 0, 'X', 'FontName', 'Times New Roman', 'FontSize',  24)
text( 0, 0.99, 0, 'Y',  'FontName', 'Times New Roman','FontSize',  24)
text(0, 0,1.03,  'Z', 'FontName', 'Times New Roman', 'FontSize',  24)