clear
clc

% ============================================================
% Frequency-Response Analysis of the Mathieu-Duffing Oscillator
% ============================================================
%
% This script calculates the amplitude-frequency response and
% equilibrium-position variation for a fixed thermal parameter.
%
% For each excitation frequency, the oscillator is integrated
% numerically. The final 45 local maxima and minima of the
% displacement are used to estimate the oscillation amplitude
% and equilibrium position.
%
% ============================================================


%% Numerical parameters

a = 0;                  % Initial time
b = 100;                % Final time
M = 100000;             % Number of integration steps

% Initial condition: [displacement, velocity]
Za = [0.03, 0];


%% Model parameters

global T_0 Omega

% Temperature parameter
T_0 = 34;


%% Frequency range

% Frequency range: 20-35 Hz
% Omega is expressed in rad/s.

freq_start = 20;        % Lower frequency [Hz]
freq_end   = 35;        % Upper frequency [Hz]
freq_step  = 0.025;     % Frequency increment [Hz]

freq_list = freq_start:freq_step:freq_end;

% Convert frequency from Hz to angular frequency [rad/s]
ome_list = 2*pi*freq_list;


%% Preallocate results

amp_list = zeros(size(ome_list));
eq_list  = zeros(size(ome_list));


%% Frequency sweep

for j = 1:length(ome_list)

    % Current excitation frequency [rad/s]
    Omega = ome_list(j);

    fprintf('Frequency = %.4f Hz (%d/%d)\n', ...
            freq_list(j), j, length(ome_list));


    %% Numerical integration

    [t,Z] = rks4('mensys',a,b,Za,M);

    % Displacement
    xx = Z(:,1);


    %% Identify local maxima and minima

    idx_max = locmax(xx);
    idx_min = locmin(xx);


    %% Retain the final 45 extrema

    N_extrema = 45;

    if numel(idx_max) >= N_extrema && ...
       numel(idx_min) >= N_extrema

        idx_max = idx_max(end-N_extrema+1:end);
        idx_min = idx_min(end-N_extrema+1:end);

    end


    %% Calculate amplitude and equilibrium position

    if ~isempty(idx_max) && ~isempty(idx_min)

        max_avg = mean(xx(idx_max));
        min_avg = mean(xx(idx_min));

        % Oscillation amplitude
        amp_list(j) = (max_avg - min_avg)/2;

        % Mean equilibrium position
        eq_list(j) = (max_avg + min_avg)/2;

    else

        % Fallback when extrema cannot be identified
        amp_list(j) = 0;
        eq_list(j) = mean(xx);

    end

end


%% Save numerical results

response_data = [freq_list(:), ...
                 ome_list(:), ...
                 amp_list(:), ...
                 eq_list(:)];

save('frequency_response.dat', ...
     'response_data', '-ascii');


%% Amplitude-frequency response

figure

plot(ome_list,amp_list,'LineWidth',1)

xlabel('\Omega (rad/s)','FontSize',16)
ylabel('Amplitude (m)','FontSize',16)

title(sprintf('Amplitude-Frequency Response for T_0 = %.2f',T_0), ...
      'FontSize',12)

grid on
xlim([ome_list(1),ome_list(end)])


%% Equilibrium-position response

figure

plot(ome_list,eq_list,'LineWidth',1)

xlabel('\Omega (rad/s)','FontSize',16)
ylabel('Equilibrium Position (m)','FontSize',16)

title(sprintf('Equilibrium Position vs. Frequency for T_0 = %.2f',T_0), ...
      'FontSize',12)

grid on
xlim([ome_list(1),ome_list(end)])