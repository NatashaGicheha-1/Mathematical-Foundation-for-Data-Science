% Call the function
a=0; b=2; c=-3; % Coefficients
roots = quadratic_solver(a,b,c)

%% Define the function that returns real roots only
function roots = quadratic_solver(a,b,c)
if a ==0
    disp('The equation is NOT quadratic.')
else

% Quadratic formula: x = [-b +/- sqrt(b^2 - 4ac)]/2a

D = b^2 - 4*a*c % Discriminant

% NB:
% If D > 0, the roots are real and distinct
% If D = 0, the roots are real and equal
% If D < 0, the roots are complex conjugates

if D>0
    roots(1) = (-b + sqrt(D))/(2*a);
    roots (2) = (-b - sqrt(D))/(2*a);

elseif D == 0
    [roots(1), roots(2)] = deal((-b + sqrt(D)) /(2*a));

elseif D < 0
    roots = [];
    disp('No real roots.')
end
end
end