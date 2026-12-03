%% 3D plot - Three Dimension (also called surface)
% E.g., If you want to know how BMI varies with weight and height independently or jointly
% There are 6 commands for generating 3D plots
% 1) surf, 2) waterfall, 3) plot3, 4) mesh, 5) contour, 6)contourf
%---------------------------------------------------------------------
clear; clc;

% Example
% Given data ones
%   X: weight in kg
%   Y: height in max
%   Z: BMI
% weight on x-axis, height on y-axis, BMI on z-axis

%% Data
X = [100 15 20 25 30 35 40 45 50 55 60 65 70 75 80]; % weight in kg
Y = [0.5 0.6 0.55 0.7 0.72 1.1 1.7 1.63 1.9 1.3 1.65 1.80 1.34 1.85 1.53]; %height in max
length(X)
[X,Y] = meshgrid(X,Y); % define coordinates of the 2D grid
Z = X./Y.^2; % BMI - weight / height^2

%% Plotting: using subplots
% Divide the figure window into 6 parts (2rows, 3columns)
figure(1)
subplot(2,3,1); surf(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('surf')


subplot(2,3,2); mesh(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('surf')


subplot(2,3,3); plot3(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('plot3')

subplot(2,3,4); waterfall(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('waterfall')

subplot(2,3,5); contour(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('contour')

subplot(2,3,6); contourf(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('contourf')

figure(2) % with colorbar
surf(X,Y,Z);
xlabel('weight (kg)'); ylabel('height ( m)'); zlabel('BMI');
title('surf')
colorbar

%% Bonus for Midsem Exam
% This task helps relate the surface plots to real life situations
% Divide the map of Kenya into partial grid cells of 10km by 10km resolution
% Extract the coordinates at the midpoint/centroid of each grid cell
% TODO1: Download gridded temperature data of Kenya as at 28th October 2026
% ECMWF website as a csv file or TIF file on NetCDF file
% You may need to create an account on Copernicus Climate Data Source

% TODO2: Download Shapefile for Kenya from GADM version 4.1

% TODO3: Plot a map of Kenya with the temperature values at each point
% Show the various temperature values using a colorbar

%% figure
