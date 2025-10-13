clc;
clear all;
close all;

t = -pi:0.01:pi;
T = 2*pi;
w0 = 2*pi/T;

res = zeros(size(t));

for n = -50:90
    if n == 0
        cn = 4;
    else
        cn = (4/pi) * (1 - (-1)^n) / (i*n);
    endif

    res = res + cn * exp(i * n * w0 * t);
endfor

figure(1);
plot(t, real(res), 'LineWidth', 1.5);

