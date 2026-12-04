clear;
clc;

%% 1. Output sum of odd numbers between 100 and 10,000
odd_numbers = 101:2:9999
total_sum = sum(odd_numbers);
fprintf('Sum off odd numbers between 100 and 10,000 = %d\n', total_sum);

%% 2. Advantages of using syms over matrix inversion method for solving systems of simultaneous equations
%{
 i) Solves Non-linear equations - matrix inversion is strictly limited to
 linear systems of equations  while symbolic package (syms) can handle
 non-linear terms such as powers, roots and trigonometric functions.
 
 ii) Handles Systems with Free Parameters - if equations contain unknown
 constants/coefficients e.g ax + by = c, syms can derive a general solution
 in terms of symbolic variables while matrix inversion requires all
 coefficients to be known numerical constants.
%}

%% 2b) Write a MATLAB script to solve the following simultaneous equations. [2 Marks]
%{
x^2 + 3Y = 15
2 + 3y = 15
%}

% Solution:
% Use symbolic package - system is non linear due to x^2

% Define symbolic variables
syms x y

% Define equations
eq1 = x^2 + 3*y == 15;
eq2 = x - 2*y == -1;

% Solve the system
sol = solve([eq1, eq2], [x, y]);

% Display solutions
disp('Solutions for x:');
disp(double(sol.x));

disp('Solutions for y:');
disp(double(sol.y));

%% 3. Difference between nested functions and sub functions in MATLAB
% Nested functions = function defined inside the main function
% Sub functions = functions were defined outside the main function

%% 3b. Write a function cylinder(r,h) that calculates the volume of a cylinder, where r is the radius and h is the height. Incorporate a try-catch block to handle invalid user inputs (e.g., string inputs instead of numeric values) and ensure that only real numbers are accepted. 
function V = cylinder(r, h)
try
    % Validate that inputs are numeric, real, and scalar
    if ~isnumeric(r) || ~isnumeric(h) || ~isreal(r) || ~isreal(h)
        error('Inputs must be real numbers.');
    end
    if ~isscalar(r) || ~isscalar(h)
        error('Inputs must be scalar values.');
    end
    if r < 0 || h < 0
        error('Radius and height must be non-negative.');
    end

    % Call nested function to compute volume
    V = calc_volume();

catch ME
    fprintf('Error: %s\n', ME.message);
    V = [];
end

% Nested Function
    function vol = calc_volume()
        % Directly accesses 'r' and 'h' from parent workspace
        vol = pi * (r^2) * h;
    end
end

%% 4. Difference between a for loop and a while loop in MATLAB
% for loop: Used when the exact number of iterations is known in advance (executes a set number of times over a specified array or range).

    % while loop: Used when execution depends on a continuous condition being true; runs indefinitely until the condition evaluates to false
%% 4b. Write a MATLAB code that counts and outputs the total number of even numbers between 100 and 10,000 (inclusive) that are divisible by 7.
count = 0;

for n = 100:10000
    % Check if number is even and divisible by 7
    if mod(n, 2) == 0 && mod(n, 7) == 0
        count = count + 1;
    end
end

fprintf('Total count of even numbers between 100 and 10,000 divisible by 7: %d\n', count);
%% 5. Write a function simpson(f,a,b,n) in MATLAB that computes the Simpson's rule:
%{
∫
b
a
f(x)dx ≈
h
3

f(x0) + 4 (f(x1) + f(x3) + · · · + f(xn−1))
+2 (f(x2) + f(x4) + · · · + f(xn−2)) + f(xn)

.
where h = (b − a)/n is the step-size and xi = a + ih is the ith node for i = 0, 1, 2, · · · , n.
This formula requires n to be an even number. You must first check that this condition is
satisfied, if not display an error. Test your code given f(x) = 1
1 + x
3
for 1 ≤ x ≤ 3. Use
fprintf function to format the output
%}

% === Main Test Script ===
f = @(x) 1 ./ (1 + x.^3);
a = 1;
b = 3;
n = 4;

% Call the Simpson's rule function
approx_integral = simpson(f, a, b, n);

% Format and display the output using fprintf
fprintf('The approximate integral using Simpson''s rule is: %.6f\n', approx_integral);


% === Simpson Function Definition ===
function I = simpson(f, a, b, n)
% Check if n is an even number
if mod(n, 2) ~= 0
    error('Error: Number of subintervals (n) must be an even number.');
end

% Step size
h = (b - a) / n;

% Nodes and function evaluations
x = a:h:b;
y = f(x);

% Summation terms for Simpson's 1/3 rule
sum_odd = sum(y(2:2:end-1));   % f(x_1) + f(x_3) + ... + f(x_{n-1})
sum_even = sum(y(3:2:end-2));  % f(x_2) + f(x_4) + ... + f(x_{n-2})

% Final calculation
I = (h / 3) * (y(1) + 4 * sum_odd + 2 * sum_even + y(end));
end

A=[2 3 4 5 6];
B=[1 2 3 4 5];
C=A.*B;
disp(C)

