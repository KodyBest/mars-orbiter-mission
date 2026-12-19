clear;
clc;
close all;

% Mars Surface Reconnaissance Orbiter (MSRO)
% Preliminary Circular Orbit Analysis
% Author: Kody Best

%% Known Parameters

mu = 42828.375;   % Mars gravitational parameter (km^3/s^2)
R = 3389.5;       % Mean radius of Mars (km)
h = 300;          % Orbital altitude (km)
sol = 1479;       % Martian solar day (min)

%% Orbital Calculations

r = R + h;              % Orbital radius (km)
v = sqrt(mu/r);         % Orbital velocity (km/s)
T = (2*pi*r)/v;         % Orbital period (seconds)
T_min = T/60;           % Orbital period (minutes)
N = sol/T_min;          % Number of orbits per sol

%% Display Results

fprintf('Mars Orbital Analysis\n');
fprintf('Orbital altitude: %.1f km\n', h);
fprintf('Orbital radius: %.1f km\n', r);
fprintf('Orbital velocity: %.3f km/s\n', v);
fprintf('Orbital period: %.2f minutes\n', T_min);
fprintf('Orbits per sol: %.2f\n', N);

%% Orbital Altitude Trade Study

h_range = 150:10:1500;       % Altitude range (km)
r_range = R + h_range;

v_range = sqrt(mu./r_range);
T_range = (2*pi*r_range./v_range)/60;

%% Orbital Velocity Graph

figure;
plot(h_range, v_range, 'b', 'LineWidth', 2);
hold on;
plot(h, v, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

xlabel('Orbital Altitude (km)');
ylabel('Orbital Velocity (km/s)');
title('Mars Orbital Velocity vs. Altitude');
legend('Circular Orbit', 'Selected Orbit');
grid on;

%% Orbital Period Graph

figure;
plot(h_range, T_range, 'b', 'LineWidth', 2);
hold on;
plot(h, T_min, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

xlabel('Orbital Altitude (km)');
ylabel('Orbital Period (min)');
title('Mars Orbital Period vs. Altitude');
legend('Circular Orbit', 'Selected Orbit');
grid on;

%% Export Engineering Graphs

exportgraphics(figure(1), ...
    'orbital_velocity.png', 'Resolution', 300);

exportgraphics(figure(2), ...
    'orbital_period.png', 'Resolution', 300);
