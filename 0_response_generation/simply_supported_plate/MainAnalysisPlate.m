% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load AllMats.mat 

ray=sqrt(eig(stiff,mass));  %rayleigh damping
f=ray/2/pi;         %frequency in Hz
w1=ray(1);
w2=ray(2);
% Xi1=0.03;           %assumed damping ratio
% Xi2=0.03;
Xi1=0.01;           %assumed damping ratio
Xi2=0.01;
 
alfa=2*w1*w2*(w2*Xi1-w1*Xi2)/(w2^2-w1^2);
beta=2*(w1*Xi2-w2*Xi1)/(w1^2-w2^2);
damp=alfa*mass+beta*stiff;

%% Forcing Function



load TimeForceHistory.mat
t=TimeForceHistory(:,1);
ff=TimeForceHistory(:,2);

% DiscretizedLoc=linspace(0, L, Nel+1);


LoadAtNode = 259;
VertDofNode = 3*LoadAtNode-2;
Transform2ReducedDof = find(idx==VertDofNode);



%% Dynamic Analysis

n=size(mass, 1);  % number of DOFs

% State transition matrix
A=zeros(2*n);
A(1:n,n+1:2*n)=eye(n);
A(n+1:2*n,1:n)=-inv(mass)*stiff;
A(n+1:2*n,n+1:2*n)=-inv(mass)*damp;
   
% Excitation localization matrix 
locat=zeros(n,1); 
% locat(5)=1.0;   % for fixed-fixed and cantilevered
locat(Transform2ReducedDof)=1.0;   % for simply supported  (the force is applied to 5 m distance from the left)  % make sure to put even number to specify that the force is in vertical degree of freedom
B=zeros(2*n,1);
B(n+1:2*n)=inv(mass)*locat;

% initial condition
X0=zeros(2*n,1);   % initial conditions
[Y,X]=lsim(A,B,A,B,ff,t,X0);

% Acceleration response
DispResp=X(:,1:n);
VelResp=Y(:, 1:n);
AccResp=Y(:,n+1:2*n);

MainIndex= reshape(1:651, [31 21]);
NewMainIndex = MainIndex(2:end-1, 2:end-1);
InterestedDOFinOriginal= NewMainIndex(:)*3-2;
% InterestedDOFinReducedDof = find(idx==InterestedDOFinOriginal);
InterestedDOFinReducedDof = find(ismember(idx, InterestedDOFinOriginal));

VertDispResp=DispResp(:, InterestedDOFinReducedDof);
VertVelResp=VelResp(:, InterestedDOFinReducedDof);
VertAccResp=AccResp(:, InterestedDOFinReducedDof);

save VertDispResp.mat VertDispResp
save VertVelResp.mat VertVelResp
save VertAccResp.mat VertAccResp





