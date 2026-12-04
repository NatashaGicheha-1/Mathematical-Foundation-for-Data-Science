%% Modify the Trapezoidal Rule script to implement Simpson's 1/3rule
% I = (h/3)*(f0 + 4*(f1+f3+f5+...+f_{n-1} + 2*(f2+f4+f6+...+f_{n - 2}+fn)
% Restriction : n MUST be an even number!! we cannot use n = 5; (formula
% will fail) Use same example but with n = 6
clear; clc;

%% Example 1
f = @(x) 1 ./ (1+x); % integrand
a = 0; b = 2; % limits
n = 6; % sub-divisions

% Call the function
I = simpson(f,a,b,n);
fprintf('The value of the integral is %.6f\n', I) % answer correct to 6 dp

%% Define the function
function I = simpson(f,a,b,n)
h = (b - a)/n;
x = a:h:b; %1st row in the table
F = f(x) %
I = (h/3)*(F(1) + 4*sum(F(2:2:n)) + 2*sum(F(3:2:n-1)) + F(n+1));
end
