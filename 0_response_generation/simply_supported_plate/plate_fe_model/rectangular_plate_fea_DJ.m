% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

iu=0;  % it means that it is in SI unit (if it were 1 then, it means FPS unit)
fig_num=1;
[fig_num,number_nodes,node_matrix,element_matrix,nelem,...
       nodex,nodey,nx,ny,node1,node2,node3,node4,dof,L,W]=...
                rectangular_plate_nodes_elements_DJ(fig_num);
            
            
[D,rho,mu,beta,thick]=rectangular_plate_materials_DJ(iu,L,W);
rho_s=rho*thick;

[mass,stiff,total_volume,total_mass]=rectangular_plate_mass_stiff_DJ...
  (nelem,nodex,nodey,node1,node2,node3,node4,mu,beta,thick,dof,rho,D);   

mass_unc=mass;
stiff_unc=stiff;


%%

% disp('  ');
% disp(' Select boundary Condition ');
% disp(' 1=all free   2=corners pinned  3=corners fixed  4=other ');
% disp('  ');
% ibc=input(' ');

ibc = 4; % first trying with the simply supported case

%
if(ibc ~=1)
%    
  [constraint_matrix,ibc,e1,e2,e3,e4]=rectangular_plate_constraints_DJ(nx,ny,ibc);
%
  [mass,stiff,pp,con]=...
    rectangular_plate_apply_constraints(constraint_matrix,ibc,mass,stiff);
end
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
if(ibc==1 || (e1+e2+e3+e4)==4)
    rigid=1;   % rigid body mode case
else
    rigid=0;
end
%

%%

[fn,omega,ModeShapes,MST,nv]=Generalized_Eigen_fea(stiff,mass,rigid);
%
mstore=mass;
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
if(ibc ~=1)
    [ModeShapesCorr]=mode_shape_correction(dof,pp,con,ModeShapes);
end

AA = ModeShapesCorr(:, 1);
BB = ModeShapes(:, 1);
[tf,idx] = ismember(BB,AA);
% [sharedVals,idxsIntoA] = intersect(AA,BB,'stable');

% Check = 2;
% AA_C = ModeShapesCorr(:, Check);
% BB_C = ModeShapes(:, Check);
% [tf_C,idx_C] = ismember(BB_C,AA_C);
% % [sharedVals_C,idxsIntoA_C] = intersect(AA_C,BB_C,'stable');

save AllMats.mat stiff mass fn ModeShapesCorr idx













