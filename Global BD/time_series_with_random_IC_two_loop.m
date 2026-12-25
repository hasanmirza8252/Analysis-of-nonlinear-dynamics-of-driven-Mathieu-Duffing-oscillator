clear all
clc 
% ============================================================
% Time-Series Generation with Random Initial Conditions
% ============================================================
%
% This script generates displacement and velocity time series
% for the nonlinear oscillator for a range of T_0 values.
%
% For each T_0, 51 trajectories are generated using randomly
% selected initial displacements in the interval [-0.03, 0.03],
% while the initial velocity is set to zero.
%
% The resulting displacement and velocity time series are
% stored in separate ASCII data files for subsequent analysis,
% including bifurcation-diagram construction.
%
% ============================================================

a = 0;                  % Initial time
b = 100;                % Final time
M = 100000;             % Number of integration steps
%% Global model parameter
global T_0
%% Main parameter loop
for j=1:1000
    j
 T_0 = 0 + (0.0400)*(j-1);
  T_02(j) = T_0;
  % Random initial displacement
for i = 1:51
    i
    xmin=-0.03;xmax=0.03;
    wx=xmin+(xmax-xmin)*rand(1);
    wx3(i) = wx;
    % Initial condition:
    % [displacement, velocity]
    Za = [wx, 0];       
 %% Numerical integration
    [T, Z] = rks4('mensys', a, b, Za, M); 
    xx = Z(:,1); % displacement
    yy = Z(:,2); % velocity
    %% Store time series
    xmplot(i,:)=xx;
    ymplot(i,:)=yy;

    
    figure(1)
    plot(T, xx, 'r.-')
    xlabel('time')
    ylabel('x')  
    grid on
    pause(1)

    figure(2)
    plot(T, yy, 'b.-')
    xlabel('time')
    ylabel('y')
    grid on
    pause(0.1)

    clear xx yy
end
%% Save time-series data for the current T_0
save(sprintf('xmplot_%d.dat', j), 'xmplot', '-ascii');
save(sprintf('ymplot_%d.dat', j), 'ymplot', '-ascii');
end
%% Save time vector
save time.dat T -ascii
