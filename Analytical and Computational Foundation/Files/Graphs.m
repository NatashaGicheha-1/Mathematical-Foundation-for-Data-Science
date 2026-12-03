clear;clc;

%% Data
X = [1 3 5 8 11 13 15 20];
Y1 = [0 10 15 18 11 5 3 2];
Y2 = [30 25 22 20 16 14 8 5]

%% Basic plot
figure(1)
plot(X,Y1,'-.r', 'LineWidth',1.5)
xlabel('X')
ylabel('Y1')
title('Graph of X vs Y1')

figure(2)
plot(X,Y2,'-b', 'LineWidth',1.5)
xlabel('X')
ylabel('Y2')
title('Graph of X vs Y2')

figure(3)
%Y1 and Y2 on the same axes
plot(X,Y1,'-.r',X,Y2,'-b')
xlabel('X')
ylabel('Y1 and Y2')
title('Both Plots On The Same Axes')
legend('Y1', 'Y2')
grid on
axis tight

figure(4)
% Plot Y1 and Y2 on different set of axes but within the same figure window
% Use sub plot
subplot(1,2,1)
plot(X,Y1,'-.r', 'LineWidth',1.5)
xlabel('X')
ylabel('Y1')
title('Graph of X vs Y1')

subplot(1,2,2)
plot(X,Y2,'-b', 'LineWidth',1.5)
xlabel('X')
ylabel('Y2')
title('Graph of X vs Y2')