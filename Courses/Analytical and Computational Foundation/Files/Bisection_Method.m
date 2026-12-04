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