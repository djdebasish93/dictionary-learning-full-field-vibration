% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

MainIndex= reshape(1:651, [31 21]);
NewMainIndex = MainIndex(2:end-1, 2:end-1);
NewMainIndexLong = NewMainIndex(:);

load VertDispResp.mat

NewVertDispResp=zeros(size(VertDispResp, 1), 651);
NewVertDispResp(:, NewMainIndexLong) = VertDispResp;


x = 0:0.1:3;
y = 0:0.1:2;
[X,Y] = meshgrid(x,y);

X_n = X';
Y_n = Y';


% for i=1:size(NewVertDispResp, 1)
%     
%     Z = reshape(NewVertDispResp(i, :)', [31 21]);
%     figure(1)
%     m=mesh(X_n, Y_n, Z)
%     pause(0.1)
%     
% %     clf
% delete(m)
%     clearvars Z
% end



i = 4000;
    Z = reshape(NewVertDispResp(i, :)', [31 21]);
    figure(1)
    m=mesh(X_n, Y_n, Z)
%     m=surf(X_n, Y_n, Z)
    colormap default
    colorbar
%     view(2)
    