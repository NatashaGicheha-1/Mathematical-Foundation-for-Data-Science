clc
clear
close all
%% Q1
% Prompt user for input
weight = input('Enter your weight (kg): ');
height = input('Enter your height (m): ');

% Calculate BMI
BMI = weight / (height^2);

% Determine BMI category
if BMI < 18.5
    category = 1;    % Underweight
elseif BMI < 25
    category = 2;    % Healthy
elseif BMI < 30
    category = 3;    % Overweight
else
    category = 4;    % Obese
end

% Classify using switch-case
switch category
    case 1
        classification = 'Underweight';
    case 2
        classification = 'Healthy';
    case 3
        classification = 'Overweight';
    case 4
        classification = 'Obese';
end

% Display results
fprintf('BMI = %.1f\n', BMI);
fprintf('Classification: %s\n', classification);

%% Question 2
% Build a 6x6 tridiagonal matrix using nested loops
A = zeros(6,6);

% Construct matrix A
for i = 1:6
    for j = 1:6
        if i == j
            A(i,j) = 4;      % Main diagonal
        elseif abs(i-j) == 1
            A(i,j) = -1;     % Sub- and super-diagonal
        end
    end
end

% Define b
b = (1:6)';

% Solve Ax = b
x = A\b;

% Compute residual norm
residual = norm(A*x - b);

% Compute determinant and condition number
detA = det(A);
condA = cond(A);

% Display results
disp('Matrix A:')
disp(A)

disp('Solution x:')
disp(x)

fprintf('Residual norm = %.6e\n', residual);
fprintf('det(A) = %.6f\n', detA);
fprintf('cond(A) = %.6f\n', condA);

%% Question 3
% Plot y1 = sin(x) and y2 = x*exp(-x/3)

% Generate 400 points
x = linspace(0,4*pi,400);

% Compute functions
y1 = sin(x);
y2 = x .* exp(-x/3);

% Plot
figure;
plot(x,y1,'b-','LineWidth',2);
hold on;
plot(x,y2,'r--','LineWidth',2);

% Find maximum of y2
[maxY2, idx] = max(y2);
xMax = x(idx);

% Mark maximum point
plot(xMax,maxY2,'ko','MarkerSize',8,...
    'MarkerFaceColor','k');

% Print maximum value and location
fprintf('Maximum of y2 = %.4f\n', maxY2);
fprintf('Occurs at x = %.4f\n', xMax);

% Labels and formatting
xlabel('x');
ylabel('y');
title('Plot of y_1 = sin(x) and y_2 = xe^{-x/3}');
legend('y_1 = sin(x)', ...
    'y_2 = xe^{-x/3}', ...
    'Maximum of y_2', ...
    'Location','best');
grid on;

%% Question 4
% Composite Trapezoidal Rule for integral of sin(x) from 0 to pi

exact = 2;              % Exact value
nValues = [10 100 1000];

for k = 1:length(nValues)

    n = nValues(k);
    h = pi/n;

    sumTerms = 0;

    % Interior points
    for i = 1:n-1
        x = i*h;
        sumTerms = sumTerms + sin(x);
    end

    % Trapezoidal rule
    I = (h/2) * (sin(0) + 2*sumTerms + sin(pi));

    % Absolute error
    error = abs(exact - I);

    fprintf('n = %d\n', n);
    fprintf('Approximation = %.10f\n', I);
    fprintf('Absolute Error = %.10e\n\n', error);

end

% Comment:
% As n increases by a factor of 10,
% the error decreases significantly.
% The composite trapezoidal rule has
% second-order accuracy O(h^2), so
% reducing h by 10 approximately
% reduces the error by 100.

%% Question 5
% Solve x^3 - 2x - 5 = 0 using the bisection method

% Define function
f = @(x) x.^3 - 2*x - 5;

% Parameters
a = 2;
b = 3;
tol = 1e-6;
maxIter = 100;

if f(a)*f(b) > 0
    error('f(a) and f(b) must have opposite signs.');
end

iter = 0;

while (b-a)/2 > tol && iter < maxIter

    c = (a+b)/2;

    if f(c) == 0
        break;
    elseif f(a)*f(c) < 0
        b = c;
    else
        a = c;
    end

    iter = iter + 1;

end

root = (a+b)/2;
fprintf('Root = %.6f\n', root);
fprintf('Iterations = %d\n', iter);

% Display results
fprintf('Root = %.6f\n', root);
fprintf('Iterations = %d\n', iter);