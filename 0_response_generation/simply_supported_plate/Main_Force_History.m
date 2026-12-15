% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Data-driven full-field vibration response estimation from limited measurements in real-time using dictionary learning and compressive sensing"
% Engineering Structures. https://doi.org/10.1016/j.engstruct.2022.115280
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% matlab code generating the forcing function separately as it involves the
% random function and saving it for later

clc; clear all; close all

%% Forcing Function

% ForceAmplitude=100; % in Newton
% Duration=50; % in seconds
% dt=0.0025;

% much simpler scenario consideration
ForceAmplitude=100; % in Newton
Duration=20; % in seconds
dt=0.001;

t=(dt:dt:Duration)';
ff=ForceAmplitude*randn(numel(t),1);

% wf=5; % forcing function frequency is assumed to be 5 Hz
% ff=ForceAmplitude*sin(2*pi*wf*t);
% ff=ForceAmplitude*sin(wf*t);

% ForceHistory=[zeros(1,2); [t, ff]];

t=[0; t]; ff=[0; ff];

fs=1/dt;   % sampling rate is 400 Hz, Nyquist rate 
[freq_NR, Power_NR] = DJ_FFT(ff, fs);

% figure
% plot(t,ff)

figure
subplot(211); plot(t,ff);
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude (N)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% legend({'Northridge Earthquake'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  

subplot(212); plot(freq_NR, Power_NR, 'k')
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude (N)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');

% TimeForceHistory=[t, ff];
% save TimeForceHistory.mat TimeForceHistory

%% Trying to do butterworth filtering so that the forcing function looks smooth

% fl=0.1; fh=20;
% 
% [b, a]=butter(6, [2*fl/fs 2*fh/fs]);

% ff_new=filtfilt(b, a, ff);

fc=20;
[b,a] = butter(6,fc/(fs/2));
ff_new=filtfilt(b, a, ff);

[freq_new, Power_new] = DJ_FFT(ff_new, fs);


figure
subplot(211); plot(t,ff_new);
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude (N)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% legend({'Northridge Earthquake'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  

subplot(212); plot(freq_new, Power_new, 'k')
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 );
xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude (N)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');


TimeForceHistory=[t, ff_new];
save TimeForceHistory.mat TimeForceHistory




