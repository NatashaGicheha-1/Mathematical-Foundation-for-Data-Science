clear; clc;
%% Question
%{
Write a script that prompts the user for his/her weight (in kg) and height
(in m), then compute the body mass index that classifies the person into

Category 1: Underweight (BMI <= 18.5)
Category 2: Healthy (18.5<= BMI <= 24.9)
Category 3: Overweight (25 <= BMI < 29.9)
Category 4: Obesity (BMI >=30)
%}
% Use (a) if --else (b) switch case

% Prompt user for inputs
weight = input('Enter weight in kg: ');
height = input('Enter height in m: ');

% Calculate Body Mass Index (BMI)
BMI = weight / (height^2);
fprintf('Calculated BMI: %.2f\n\n', BMI);

%% (a) Using if-elseif-else
if BMI < 18.5
    fprintf('Category 1: Underweight\n');
elseif BMI <= 24.9
    fprintf('Category 2: Healthy\n');
elseif BMI < 30
    fprintf('Category 3: Overweight\n');
else
    fprintf('Category 4: Obesity\n');
end

%% (b) Using switch-case
switch true
    case BMI < 18.5
        fprintf('Category 1: Underweight\n');
    case BMI <= 24.9
        fprintf('Category 2: Healthy\n');
    case BMI < 30
        fprintf('Category 3: Overweight\n');
    otherwise
        fprintf('Category 4: Obesity\n');
end
