clc;
clear all;
close all;

t = -5:0.01:5;
T = 2*pi;
a0 = pi/2;

res = ones(size(t)) * a0 / 2;

for n = 1:500
    an = (1 - (-1)^n) / (pi * n^2);
    bn = 1/n;
    res = res + an * cos((2*pi*n*t)/T) + bn * sin((2*pi*n*t)/T);
endfor

figure(1);
plot(t, res, 'LineWidth', 1.5);

