clear all
clc
% ============================================================
% Bifurcation-Diagram Construction from Local Minima
% ============================================================
%
% This script extracts local minima from the displacement
% time series generated for different values of T_0.
%
% For each T_0, one of the trajectories generated using
% different random initial conditions is selected. The initial
% transient is discarded, local minima are identified, and the
% final 32 minima are retained for construction of the
% bifurcation diagram.
%
% ============================================================
%% Load time vector
load time.dat
%% Global model parameter
global T_0

for i = 1:51
    i
    xmin=-0.03;xmax=0.03;
    wx=xmin+(xmax-xmin)*rand(1);
    wx3(i) = wx;
 
for j=1:1000
    j
 T_0 = 0 + (0.0400)*(j-1);
  T_02(j) = T_0;
eval (['load xmplot_',int2str(j),'.dat -ascii']); %load time series laser intensity and invertion; x=xplot(:,1); y=xplot(:,2);
eval (['v_m=xmplot_',int2str(j),';']);
v=v_m(i,:);
%calculation of local maximums of time series 
%vx=v(:,1); 
vx=v;
%figure(1)
%%%%%%%%%%%%%%%%%%%%%%%%
  %Local maxima for vx
%     subplot(2,1,1)
%     plot(time,vx)
%      title(num2str(i));
 	vx1 = vx(50000:max(size(vx)));
	lmx = locmin(vx1); % file local max: calculation position of local max of the tiem series 
 	vx2 = vx1(lmx); % local max of the time series 
%     subplot(2,1,2)
%     %  Plot bifurcation diagram v vs. t
% 	plot(vx2,'.')
% 	title(num2str(i));
% 	xlabel('n');ylabel('vx');
% 	pause(0.9)
% 	hold off        
    % matrix bifurcation diagram: the last  35 values local max of th time
    % series for each parameter R 
  %  nvx= length (vx2);
   for jv = 0:31
 	bifx(j,jv+1) = vx2(max(size(vx2))-jv); 
   end
   
end   

save(sprintf('bifx_T_%d.dat',i), 'bifx', '-ascii');

plot(T_02,bifx,'.')
xlabel('T_0')
ylabel('local max Vx')
title('bifurcation diagram')
grid
end

