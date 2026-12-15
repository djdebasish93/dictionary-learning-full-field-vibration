% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
function [PhiCurvature] = CurvaturePhi_Beam(Phi)
% curvature found out on the basis of central difference method

[NosModes, SpatialPts] = size(Phi);
Length = 50;
h = Length/(SpatialPts-1);

ExtendedPhi = [zeros(NosModes, 1), Phi, zeros(NosModes, 1)];

Phi_Future = ExtendedPhi(:, 3:end);
Phi_Past = ExtendedPhi(:, 1:end-2);
Phi_Present = ExtendedPhi(:, 2:end-1);

PhiCurvature = (Phi_Future+Phi_Past-2*Phi_Present)./h^2;


end

