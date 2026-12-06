clear; clc;
%% ADVANCED TECHNIQUES
%These improve efficient and execution speed
%

% 1. Memory pre-allocation
% E.g. consider the ODE: dy/dx = x*y;
% Approximate solution: y_(n+1)= y_{n} + h*x*y_{n}
h = 0.1; % step- size
x = 0:h:2; %
y = ones(size(x));
for n = 1:length(y) -1
    y(n+1) = y(n) + h*x(n)*y(n);
end
% plot
plot(x,y)
xlabel("x"); ylabel("y"); title("")

%% 2. MASKING
x = 0:0:5:100;
mask = (x>30 & x<60);
% Display the mask
x(mask);
fprintf("Sum of all x-values between 30 and 60 is %d\n", sum(x(mask)));
%% 3. Formatted Tale using fprintf

x = 1:5; % x values
y = abs(1-3*log(x));
fprintf("----------------------------\n");
fprintf("x\t\t|1-3log(x)|\n")
fprintf("----------------------------\n");
for i = 1:length(x)
    fprintf("%d\t\t%.4f\n",x(i),y(i));
    % what do you think is the purpose 
end
fprintf("----------------------------\n");
%% 3. Cell Arrays
% It is even bigger than a matrix
% Its elements can be matrices, strings, scalars, etc
CellArray = cell(2,1); % pre-allocate memory
% Store values in the cell
A = [2 3; 5 6];
B = [2 3 5 6];
CellArray{1,1} = A;
CellArray{2,1} = B;
% view the content of the cell
CellArray{:};
%% 5. Graphical User Interface (GUI)
% This helps you to develop dashboards or app
% use the command "appdesigner" in the command window