clear; clc;
% Interpretation means estimating values of y between the given
% Here, the polynomial must pass through all data points

%% DATA
X = [1 3 5 8 11 13 15 17 20];
Y = [0 10 15 18 16 11 5 3 2];

% View in a 2D Plot
plot(X,Y, 'ro')
xlabel('X');ylabel('Y')
title('Fitting data using polynomials')

hold on % plot on same set of axes

%% Interpolating the data using interp1()
n = 3; % degree of interpolating polynomial
% P_3(x) = ax^3 + bx^2 + cx + d
X_new = linspace(X(1), X(end));
method = {'linear', 'spline', 'pchip', 'nearest'};
i = 2; % <<< index for method picker
Y_new = interp1(X,Y,X_new,method{i}); 

% 3.Plot
plot(X_new, Y_new, 'b-')
hold off
legend('DATA', 'Fitted curve')
title(sprintf('Interpolation using: %s', method{i}))

%% TODO: 
%% 1. Explain the difference between the 4 Interpretation methods above
% linear  - Connects adjacent data points using straight-line segments.
%           Simple and fast, but produces sharp corners.

% spline  - Uses cubic spline polynomials to create a very smooth curve.
%           May overshoot between data points.

% pchip   - Piecewise Cubic Hermite Interpolating Polynomial.
%           Produces a smooth curve while preserving the shape of the data.
%           Less likely to overshoot than spline.

% nearest - Assigns the value of the nearest data point to each new point.
%           Produces a step-like (staircase) graph.

%% 2.Revisit Numerical Integration
% Numerical integration is used to estimate the area under a curve
% when an exact analytical solution is difficult or impossible.

% Common numerical integration methods:
% 1. Trapezoidal Rule (trapz)
% 2. Simpson's 1/3 Rule
% 3. Simpson's 3/8 Rule

% Example using MATLAB trapz:
Area = trapz(X,Y);

fprintf('Estimated Area Under Curve = %.4f\n', Area);

%% 3. Simpson's 3/8 Rule
% Simpson's 3/8 Rule approximates the integral of a function using
% cubic polynomials over three equal intervals.

% Formula:
% Integral ≈ (3*h/8) * [f(x0) + 3*f(x1) + 3*f(x2) + f(x3)]

% Requirements:
% 1. Data points must be equally spaced.
% 2. The number of intervals must be a multiple of 3.
%
% The X values in this dataset are:
% [1 3 5 8 11 13 15 17 20]
%
% Their spacing is:
% [2 2 3 3 2 2 2 3]
%
% Since the spacing between consecutive X values is not constant,
% Simpson's 3/8 Rule cannot be applied directly to this dataset.



%% Example
% Modified Dataset (Equal Spacing)

X = [1 3 5 7];
Y = [0 10 15 18];

% Check spacing
h = X(2) - X(1);
% h=2

fprintf('Simpson's 3/8 Estimate = %.4f\n', I);