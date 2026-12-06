clear; clc;
%% How to fit any model to data
%% General method
%% 1. Non-linear least squares method using lsqcurvefit()
% Model: y = ax^2 + bx + c
% Fit and calibrate the parameters: [a,b,c]
% Load data into workspace
data = readtable('XYData.xlsx');
plot(data.X, data.Y, 'ro')

%% NB:
% The algorithm minimizes the gap between MODEL and DATA
% iNITIAL GUESSES OF PARAMETERS
param_init = [1 1 1];

%% Optimize
[optim_params,~,~,~,~,~,~] = lsqcurvefit(@)

function y= objectiveFunc(params, xspan)
y=f(xspan);
function y=f(x)
% Parameters to be optimized
a = params(1)
b = params(2)
c = params(3)

% Define the model
y = a*x.^2 + b*x + c; 
end
end