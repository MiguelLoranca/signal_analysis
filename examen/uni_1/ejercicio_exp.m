clc;
clear all;
close all;

t = -pi:0.01:pi;
T = 2*pi;
w0 = 2*pi/T;

res = zeros(size(t));

for n = -50:90
    if n == 0
        cn = (pi / 4) - (3/2);
    else
        cn = ((3 - ((3) * ((-1)^n)) + (pi)) / (i*n)) + (( ((-1)^n) -1 ) / (i*i*n*n));
    endif

    res = res + cn * exp(i * n * w0 * t);
endfor

figure(1);
plot(t, (res), 'LineWidth', 1.5);g
