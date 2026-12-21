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
%% Orbital Inclination and Ground Track Analysis

i = 90;                 % Orbital inclination (degrees)
mission_days = 730;      % Mission duration (Earth days)

delta_lon = (T_min/sol)*360;
ground_distance = R*deg2rad(delta_lon);
total_orbits = (mission_days*24*60)/T_min;

fprintf('\nOrbital Inclination and Ground Track Analysis\n');
fprintf('Orbital inclination: %.1f degrees\n', i);
fprintf('Ground track displacement: %.2f degrees\n', delta_lon);
fprintf('Equatorial ground track distance: %.2f km\n', ground_distance);
fprintf('Total mission orbits: %.0f\n', total_orbits);

%% 3D Mars Orbital Model

theta = linspace(0, 2*pi, 1000);

% Spacecraft orbital coordinates
x = r*cos(theta);
y = r*sin(theta)*cosd(i);
z = r*sin(theta)*sind(i);

% Create Mars sphere
[X,Y,Z] = sphere(100);

figure;

surf(R*X, R*Y, R*Z, ...
    'FaceColor', [0.75 0.35 0.20], ...
    'EdgeColor', 'none');

hold on;

% Plot spacecraft orbit
plot3(x,y,z,'b','LineWidth',2);

% Plot Mars equator
plot3(R*cos(theta), R*sin(theta), ...
    zeros(size(theta)), 'k--', ...
    'LineWidth',1.5);

axis equal;
grid on;
view(35,25);

xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');

title('MSRO - 300 km Polar Orbit');
legend('Mars','Spacecraft Orbit','Equator');

camlight headlight;
lighting gouraud;

exportgraphics(gcf,'mars_3d_orbit.png', ...
    'Resolution',300);
