clear; clc;
%% Types of Loops: for, while
% Quiz: Generate this pattern 
%
% #1 Pass!
% #2 Pass!
% #3 Pass!
% #4 Fail!
% #5 Pass!
%
% TOTAL = 4/5 =80%


%% 1.For loop
for n = 1:5
    if n~=4
        fprintf('#%d Pass! \n',n)
        if n == 5
            fprintf('TOTAL = 4/5 = 80%%\n\n')
    end
else
   fprintf('#%d Fail! \n',n) 
   % continue;
   %break; stops the iterations and exits the loop. The control shifts to
   %the line just after the end of the loop
 end
end

%% 2. While Loop
fprintf('USING while Loop\n')
n= 1;
while n<=5
    if n~=4
        fprintf('#%d Pass!\n',n)
        if n == 5
            fprintf('TOTAL = 4/5 = 80%%\n\n')
        end
    else
    fprintf('#%d Fail!\n',n)   
    end
    n = n + 1; %increment
end

   %% Q2
   %{
Given the difference equation:
y_{n+1} = y_{n} + h*(3*x_{n}^2 - 5*y_{n}); h=0.2; x0=1; xn=10; y0=3;

Find the value of y when x = 10. Plot a graph of x vs y
   %}
   x0 =1; xn = 10; y0 = 3;
   h = 0.2; % step-size
   x = x0:h:xn; % x-values
   y(1) = y0; % starting y-value

   tic % start timing
   for n = 1:length(x) - 1
       y(n+1) = y(n) + h*(3*x(n)^2 - 5*y(n));
   end
   toc %stop timing

 % Display
 fprintf('when x = 10, y = %4f\n', y(end))

 %% Find y when x = 5
 fprintf('when x = 5, y = %4f\n', y(end))

 plot(x,y)
 xlabel('x')
 ylabel('y')
 title('plot of x vs y')



