clear; clc;
%% Solving ODEs in MATLAB
% ODE - this is a differential equation in which the dependent variable [y]
% function of only one independent variable [x].
% Numerically: we used these methods
% ['Euler', 'Modified Euler', 'Runge-Kutta'...]
% In MATLAB: we often use ode45() solver

% Solve
% dy/dx = 2xy
% Initial condition: y(2) = 3 ---> when x = 2, y = 3.
% Find all values of y in the interval: x in [2,5]
h = 0.01; % step-size
xspan = 2:h:3; % span of x-values between 2 and 3, in steps
y0 = 3; % starting value of y
IC = [y0]; % initial condition

% Solve the ODE using ode45() solver
[X,Y] = ode45(@f, xspan, IC);

%% Solution
x = X; % same as xspan
y = Y(:,1);

%% Visualization
% 1. Plot
plot(x,y, 'r', 'LineWidth', 1.5)
xlabel('x'); ylabel('y');
title('Solving ODE using MATLAB')
subtitle

% 2. Table
fprintf('----------------------------\n')
fprintf('x\t\ty\n')
fprintf('----------------------------\n')

for i = 1:length(x)
    fprintf('%.1f\t\t%.4f\n',x(i),y(i))
end
fprintf('----------------------------\n')


%% Define ODE Function
function dydx = f(x,y)
dydx = zeros(1,1); % pre-allocate memory
ode(1)=2*x*y;
dydx = [ode(1)]; 
end

