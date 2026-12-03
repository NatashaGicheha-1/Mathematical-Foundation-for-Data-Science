t = linspace(0,8*pi,800);
for n = 0:0.01:1
    x = exp(-n*t).*cos(6*n*t+t);
    y = exp(-n*t).*sin(6*n*t+t);
    plot(x,y)
    axis([-1 1 -1 1])
    pause(0.0001)
end