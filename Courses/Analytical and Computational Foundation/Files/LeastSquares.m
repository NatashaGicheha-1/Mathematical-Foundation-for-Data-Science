clc;
clear;
close all;

% Example observed historical data
tdata = [0 1 2 3 4 5 6 7 8 9 10];

ydata = [100 180 300 500 850 1400 ...
    2300 3700 6000 9500 14000];

% Define the logistic growth model
% p(1) = Carrying capacity (M)
% p(2) = Parameter (a)
% p(3) = Growth rate (k)
model = @(p,t) p(1)./(1 + p(2).*exp(-p(3).*t));

% Initial guesses for the unknown parameters
p0 = [50000 500 0.5];

% Fit the model using least squares
p = lsqcurvefit(model, p0, tdata, ydata);

% Display the optimized parameters
fprintf('Estimated carrying capacity M = %.2f\n', p(1));
fprintf('Estimated parameter a = %.2f\n', p(2));
fprintf('Estimated growth rate k = %.4f\n', p(3));

% Generate smooth time values for plotting
tfit = linspace(min(tdata), max(tdata), 200);

% Calculate fitted population values
yfit = model(p, tfit);

% Plot observed data and fitted model
figure;

plot(tdata, ydata, 'o', ...
    'DisplayName', 'Observed Data');

hold on;

plot(tfit, yfit, '-', ...
    'DisplayName', 'Fitted Logistic Model');

xlabel('Time');
ylabel('Population');

title('Least-Squares Logistic Model Fitting');

legend('Location', 'best');

grid on;