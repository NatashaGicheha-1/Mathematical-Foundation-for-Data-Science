clear; clc;

%% Example 1
f = @(x) 1./(1 + x); % integrand
a = 0; b = 2; %limits
n = 6; %subdivisions

%% Call the function
I = trapezoid(f, a, b, n)
fprintf('The value of the integral is %.6f\n', I)

%% Define the trapezoidal solver
function I = trapezoid(f, a, b, n)
%{
Estimate the value of the integral of f(x) with respect to x between x = a
and x = b using Trapezoidal Rule with n = 5 subdivisions
f(x) : integrand e.g. , 1/(1+x)
a : lower limit of integration
b : upper limit of integration
Compute h = (b - a)/n: step_size ( uniform interval between x - values)
x = a : h: b; % all x - values
Find the corresponding f(x) values using F = f(x)
----------------
x |x0 | x1 | x2 | x3 | ... | x_{n - 1} |xn|  NB : x1 - x0 = x2 - x1=h (step-size)
----------
f(x) | f0 | f1 | f2 | f3 | ... | f_{n-1}|fn
--------------------------------
Formula: I = (h/2)(f0 + 2(f1+f2+...+f_{n-1}) + fn);
%}
h = (b - a)/n;
x = a:h:b; %1st row in the table
F = f(x) %
 I = (h/2)*(F(1) + 2 * sum(F(2:n)) + F(n+1));
end

% Exact value of integral
I_