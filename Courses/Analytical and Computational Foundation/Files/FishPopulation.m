%% 3.
% Logistic fish population growth using ode45

clc;
clear;
close all;

% Parameters
k = 1.5;
M = 1.55e5;
y0 = 100;

% Time interval
tspan = [0 20];

% Logistic differential equation
f = @(t,y) k*y*(1 - y/M);

% Solve the differential equation
[t, y] = ode45(f, tspan, y0);

% Plot population growth
figure;
plot(t, y, 'LineWidth', 2);

xlabel('Time');
ylabel('Fish Population');
title('Fish Population Growth using ode45');
grid on;

% Display population at final time
fprintf('Population at t = %.2f = %.2f\n', ...
    t(end), y(end));

