clear; clc;
%% DATA
X =[1 3 5 8 11 13 15 17 20];
Y = [0 10 15 18 16 11 5 3 2];

% View in a 2D Plot
plot(X,Y, 'ro')
xlabel('X');ylabel('Y')
title('Fitting data using polynomials')

hold on % plot on same set of axes

%% Fitting part using polyfit() and polyval()
n = 7; % degree of the polynomial:3 = cubic, 2=quadratic
% NB: P_3(x) = ax^3 + bx^2 + cx + d
% 1st find the coefficients [a, d,c, d] - use polyfit
coef = polyfit(X,Y,n); % returns th vector [a, d,c, d]

% 2nd find curve of best fit using polyval
X_new = linspace(min(X), max(X));
Y_new = polyval(coef, X_new); %curve of best fit 

% 3.Plot the fitted curve y
plot(X_new, Y_new, 'b-')
hold off
legend('DATA', 'Fitted curve')
title(sprintf('Fitting data using polynomials of deg =%d',n))

%% TODO: Repeat the fitting procedure using exponential function instead of polynomial
%% DATA
X = [1 3 5 8 11 13 15 17 20];
Y = [0 10 15 18 16 11 5 3 2];

% Remove zero values because log(0) is undefined
idx = Y > 0;
X_fit = X(idx);
Y_fit = Y(idx);

%% Plot original data
plot(X, Y, 'ro')
xlabel('X')
ylabel('Y')
title('Fitting data using an exponential function')
hold on

%% Exponential Fit: Y = a*exp(b*X)

% Linearize the model
lnY = log(Y_fit);

% Fit ln(Y) = ln(a) + bX
coef = polyfit(X_fit, lnY, 1);

b = coef(1);
a = exp(coef(2));

% Generate fitted curve
X_new = linspace(min(X_fit), max(X_fit), 100);
Y_new = a * exp(b * X_new);

% Plot fitted curve
plot(X_new, Y_new, 'b-', 'LineWidth', 2)

hold off
legend('Data', 'Exponential Fit')
title(sprintf('Exponential Fit: y = %.3fe^{%.3fx}', a, b))
grid on