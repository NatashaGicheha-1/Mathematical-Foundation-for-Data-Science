clear; clc;
%% System of ODEs
% Example:
% ODE1: dx/dt = X - 0.2xy
% ODE2: dy/dt = 0.5xy - y
% IC : WHEN T =0, then x =8 and y = 1

%% Define the ODE System
function dYdt = f(t,Y)
dYdt = zeros(2,1);
ode(1)= x - 0.2*x.*y;
ode(2) = 0.5*x.*y - y;