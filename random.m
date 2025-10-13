clc;
clear all;
close all;

t = -5:0.01:5;
T = 10;
w0 = 2*pi/T;

res = zeros(size(t));

for n = -50:90
    if n == 0
        cn = 250 / 30;
    else
        cn = (-50 * cos(pi*n)) / ((pi*i*n)^2);
    endif

    res = res + cn * exp(i * n * w0 * t);
endfor

figure(1);
plot(t, real(res), 'LineWidth', 1.5);
