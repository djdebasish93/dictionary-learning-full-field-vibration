% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% the structure is taken from the paper "wavelet based crack detection" by zhu and Law
% Zhu, X. Q., and S. S. Law. "Wavelet-based crack identification of bridge beam from operational deflection time history."
% International Journal of Solids and Structures 43.7-8 (2006): 2299-2317.

% this is for the prelim exam

% First 10 frequencies of the structure is  0.9375, 3.7501, 8.4378,
% 15.0006,  23.4384, 33.7513, 45.9392, 60.0023, 75.9404, 93.7535 Hz

clc; clear; close all

L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter

mb=7860;        %density of material(steel) in kg/m^3

% ( Considering the simplest case that the whole beam is having the same area and same material)

width=0.5; % in m
height=1; % in m

I=1/12*width*height^3;         %moment of inertia in m^4
Ar=width*height;                             %area in m^2
E=2.1*10^11;                %young's modulus in N/m^2

kk=E*I/h; % this is the stiffness of each element

% for simply supported beam
n=Nel*2;    %no of degree of freedom
% ElementsInformation=[ 0, 1, 2, 3;
%                                                 2, 3, 4, 5;
%                                                 4, 5, 6, 7;
%                                                 6, 7, 0, 8];
                                            
ElementsInformation=zeros(Nel, 4);  % cause every element is represented by 4 DOFs
ElementsInformation(:,1)=(0:2:(Nel-1)*2)';

for i=2:4
    ElementsInformation(:,i)=ElementsInformation(:,i-1)+1;
end
ElementsInformation(end, 4)=ElementsInformation(end, 3);
ElementsInformation(end, 3)=0; 

stiff=zeros(n);
mass=zeros(n);

K=kk*[12/h/h,   6/h,  -12/h/h,  6/h;
                            6/h,     4,     -6/h,    2;
                    -12/h/h,  -6/h,   12/h/h, -6/h;
                            6/h,     2,     -6/h,    4;];
            
m = mb*h*Ar/420*[156 ,     22*h ,        54 ,        -13*h
                                  22*h,    4*h^2,       13*h,       -3*h^2
                                  54 ,    13*h   ,     156 ,        -22*h
                                 -13*h ,   -3*h^2 ,       -22*h,     4*h^2 ] ; 
                             
for i=1:Nel
p=ElementsInformation(i,:);

    for j=1:4          
        for k=1:4
            if p(j)~=0 
                if p(k)~=0
                    ii=p(j);
                    jj=p(k);
                    
                    stiff(ii,jj)=stiff(ii,jj)+K(j,k);
                    mass(ii,jj)=mass(ii,jj)+m(j,k);
                end
            end
        end
    end  
end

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

DiscretizedLoc=linspace(0, L, Nel+1);



%% Dynamic Analysis

% State transition matrix
A=zeros(2*n);
A(1:n,n+1:2*n)=eye(n);
A(n+1:2*n,1:n)=-inv(mass)*stiff;
A(n+1:2*n,n+1:2*n)=-inv(mass)*damp;
   
% Excitation localization matrix 
locat=zeros(n,1); 
% locat(5)=1.0;   % for fixed-fixed and cantilevered
locat(200)=1.0;   % for simply supported  (the force is applied to 10 m distance from the left)
B=zeros(2*n,1);
B(n+1:2*n)=inv(mass)*locat;

% initial condition
X0=zeros(2*n,1);   % initial conditions
[Y,X]=lsim(A,B,A,B,ff,t,X0);

% Acceleration response
DispResp=X(:,1:n);
VelResp=Y(:, 1:n);
AccResp=Y(:,n+1:2*n);

VertDispResp=[zeros(size(DispResp,1),1), DispResp(:, 2:2:(Nel-1)*2), zeros(size(DispResp,1),1)];
VertVelResp=[zeros(size(VelResp,1),1), VelResp(:, 2:2:(Nel-1)*2) , zeros(size(VelResp,1),1)];
VertAccResp=[zeros(size(AccResp,1),1), AccResp(:, 2:2:(Nel-1)*2), zeros(size(AccResp,1),1)];


save VertDispResp.mat VertDispResp
save VertVelResp.mat VertVelResp
save VertAccResp.mat VertAccResp

% % dt=0.0025; 
dt=0.001; 

fs=1/dt;
[freq_NR, Power_NR] = DJ_FFT(VertAccResp(:,801), fs);

figure;
subplot(211); plot(t,VertAccResp(:,801));
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude (N)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% legend({'Northridge Earthquake'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  

subplot(212); plot(freq_NR, Power_NR, 'k')
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Acc Amplitude (m/sec^2)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');

% 
% Small_TemporalCS=VertAccResp(:,801);
% save Small_TemporalCS.mat Small_TemporalCS


%% excluding the free vibration part (first 10 seconds) because then we need more basis function which incorporates the exp(-omega*t) part also

% t_new=t(1001:end);
% x_new=Small_TemporalCS(1001:end);
% 
% [freq_xnew, Power_xnew] = DJ_FFT(x_new, fs);
% 
% figure;
% subplot(211); plot(t_new, x_new);
% set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
% xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Amplitude (N)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % legend({'Northridge Earthquake'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
% 
% subplot(212); plot(freq_xnew, Power_xnew, 'k')
% set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
% xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Acc Amplitude (m/sec^2)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');



