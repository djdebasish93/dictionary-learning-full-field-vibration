% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

% 748-16 pixel is 20+3/16 inch

% 1 pixel= (20+3/16)/(748-16);

% the whole beam is represented by (748-16) = 732 pixels

BeamLoc = linspace(0, (20+3/16), 732);

BeamLocMeasured = fliplr(BeamLoc(9:end-13))';

% delete last 13 rows and first 8 rows and flip to obtain the actual
% positions

% actual beam starts from 17th pixel and ends at 748th pixel in height

% We cropped 30th pixel to 740th pixel

% That is total of 711 pixels

pixelPerInch = (20+3/16)/(748-16);

load EdgeHistoryFiltered.mat

EdgeHistoryPhysicalUnit = pixelPerInch*EdgeHistoryFiltered;

for i=1:7
    figure(10+i);
    
    for j=1:10
    subplot(3,4,j); plot(EdgeHistoryPhysicalUnit((i-1)*100+10*j, :));
    end
    
end

figure; for i=1:11; subplot(3,4,i); plot(EdgeHistoryPhysicalUnit(700+i, :)); end

% Try to sample from first 640 samples (from top) % below that vibration is
% too small to recognize

fs = 240;
dt = 1/fs;
TimeSample = dt:dt:dt*size(EdgeHistoryPhysicalUnit, 2);

save ExptDataReadyForCSDL.mat TimeSample EdgeHistoryPhysicalUnit BeamLocMeasured

