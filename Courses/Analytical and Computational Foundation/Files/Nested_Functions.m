% Nested functions = function defined inside the main function
% Sub functions = functions were defined outside the main function

%% Syntax
%{
function mainFunc()

% Call helper functions here
...

%% Helper functions
function helper1() % e.g. add()
...
end
    function helper2() % e.g. prod()
        ...
    end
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
Product = prod(a,b);
fprintf('The product is %d\n', Product)
end

%% 2. Helper function
function Sum = add(a,b)
Sum = a + b;
end

function Product = prod(a,b)
Product = a * b;
end