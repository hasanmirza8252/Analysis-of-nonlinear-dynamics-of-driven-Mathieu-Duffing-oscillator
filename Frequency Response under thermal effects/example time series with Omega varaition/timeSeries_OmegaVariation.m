clear
clc

% ============================================================
% Time-Series Examples of the Mathieu-Duffing Oscillator
% ============================================================
%
% This script generates representative displacement time series
% for selected excitation frequencies at a fixed temperature
% parameter.
%
% For each frequency, the oscillator is integrated numerically
% and the resulting displacement time series is saved together
% with its corresponding figure.
%
% ============================================================


%% Numerical parameters

a = 0;                  % Initial time [s]
b = 100;                % Final time [s]
M = 100000;             % Number of integration steps

% Initial condition: [displacement, velocity]
Za = [0.03, 0];


%% Model parameters

global T_0 Omega

% Temperature parameter
T_0 = 17.5;


%% Frequency range

% Excitation frequency range [Hz]
freq_start = 30.5;
freq_end   = 31.5;
freq_step  = 0.025;

freq_list = freq_start:freq_step:freq_end;


%% Create output directories

if ~exist('TimeSeries_JPG','dir')
    mkdir('TimeSeries_JPG');
end

if ~exist('TimeSeries_MAT','dir')
    mkdir('TimeSeries_MAT');
end


%% Generate time-series examples

for j = 1:length(freq_list)

    % Current excitation frequency [Hz]
    freq = freq_list(j);

    % Convert frequency from Hz to angular frequency [rad/s]
    Omega = 2*pi*freq;

    fprintf('Processing frequency %.2f Hz (%d/%d)\n', ...
            freq, j, length(freq_list));


    %% Numerical integration

    [t,Z] = rks4('mensys',a,b,Za,M);

    % Displacement
    xx = Z(:,1);


    %% Plot time series

    figure

    plot(t,xx,'LineWidth',1.2)

    xlabel('Time [s]','FontSize',14)
    ylabel('Displacement [m]','FontSize',14)

    title(sprintf( ...
        'Time Series at f = %.2f Hz, T_0 = %.1f', ...
        freq,T_0), ...
        'FontSize',12)

    grid on


    %% Save figure

    filename_jpg = sprintf( ...
        'TimeSeries_JPG/TimeSeries_%.2fHz.jpg',freq);

    saveas(gcf,filename_jpg);

    close(gcf)


    %% Save numerical data

    filename_mat = sprintf( ...
        'TimeSeries_MAT/TimeSeries_%.2fHz.mat',freq);

    save(filename_mat,'t','xx','freq','Omega','T_0');

end


fprintf('\nTime-series generation completed.\n');
