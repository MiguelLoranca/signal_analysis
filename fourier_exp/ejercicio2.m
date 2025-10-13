clc;
clear all;
close all;

t = -0:0.01:pi;
T = pi;
w0 = 2*pi/T;

res = zeros(size(t));

for n = -50:90
    if n == 0
        cn = pi / 2;
    else
        cn = -1/(i * 2 * n);
    endif

    res = res + cn * exp(i * n * w0 * t);
endfor

figure(1);
plot(t, real(res), 'LineWidth', 1.5);

