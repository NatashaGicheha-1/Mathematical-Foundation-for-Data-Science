clear;
clc;

%NB: We use (@) when creating function handles e.g y = x^2 + 3x - 4 can be
%written as:
y = @(x) x^2 + 3*x - 4; % meaning y = f(x)

%% Find the value of y when x = 2.5;
fprintf('When x = 2.5, y = %.2f\n', y(2.5))

%% Find the value of y when x = -4.1;
fprintf('When x -4.1, y = %.2f\n', y(2.5)) %

%% Defining a function of more than one variable
% e.g z= xy^2 + 2x - y + 7
z = @(x,y) x*y^2 + 2*x - y + 7 ; % meaning z = f(x,y) -- 2 independent variables

%% Find the value of z when x = 2.5 and y = 1.3
%% Piecewise functions --- they have more than one branch
% e.g. y = 12x if x<3, else y = 5-x^2 if x>=3

%% Define below using a function handle
y = @(x) (x<3).*(12*x) + (x>=3).*(5-x^2);

% Find the value of y when x = 10;
fprintf('When x = 10, then y = %.2f\n', y(10))

%% Given y = 12x, if x < 3 and 5-x^2, if x>=3
% Define the piecewise function handle using logical conditions
y = @(x) (x < 3) .* (12 * x) + (x >= 3) .* (5 - x.^2);

% Example evaluations:
x1 = 2;   % x < 3  -> 12 * 2 = 24
x2 = 3;   % x >= 3 -> 5 - 3^2 = -4
x3 = 10;  % x >= 3 -> 5 - 10^2 = -95

fprintf('When x = %d, y = %d\n', x1, y(x1));
fprintf('When x = %d, y = %d\n', x2, y(x2));
fprintf('When x = %d, y = %d\n', x3, y(x3))

%% Given y = 0.0005T(T - 5 sqrt(40 - T) when 5<= T<= 40, and 0 otherwise find y when T = 25
% Define the piecewise function handle
y = @(T) (T >= 5 & T <= 40) .* (0.0005 * T .* (T - 5) * sqrt(40 - T)) + (T < 5  | T > 40).0;

% Evaluate at T = 25
T = 25;
ans_y = y(T);

% Display the result
fprintf('When T = %d, y = %.4f\n', T, ans_y);