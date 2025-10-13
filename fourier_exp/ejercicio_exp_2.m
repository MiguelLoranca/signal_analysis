clc;
clear all;
close all;

t = -pi:0.01:pi;
T = 2*pi;
w0 = 2*pi/T;

res = zeros(size(t));

for n = -50:90
    if n == 0
        cn = pi / 4;
    else
        cn = (1/(2*i*n)) + ((cos(n*pi) - 1) / (2*pi*i*i*n*n));
    endif

    res = res + cn * exp(i * n * w0 * t);
endfor

figure(1);
plot(t, (res), 'LineWidth', 1.5);
