clear;
clc;

%% SYNTAX OF A SUB FUNCTION
%{
function mainFunc() % MUST BE AT THE TOP
% call all functions here
...
end

% Syntax of a sub-function
function subFunc() %e.g area of a triangle
...
end
%}
%% 1. Main / Primary function
function myMainFunc()

% Define parameters
a = 5; b = 8;

% Add 2 numbers
Sum = add(a,b);
fprintf('The sum is %d\n', Sum)

% Product of 2 numbers
Product = MyProd(a,b);
fprintf('The product is %d\n', Product)
end

%% 2. Sub-functions
function Sum = add(a,b)
Sum = a + b;
end

function Product = prod(a,b)
Product = a * b;
end
