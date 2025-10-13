clc;
clear all;
close all;

t = -5:0.01:5;
T = 10;
a0 = 250 / 15;
%an = ((500) / ((pi * n) ^ 2)) * (cos(pi*n));
bn = 0

res = ones(size(t)) * a0 / 2;

for n = 1:50
    an = ((100) / ((pi * n) ^ 2)) * (cos(pi*n));
    res = res + (an * cos((2*pi*n*t)/T)) + (bn * sin((2*pi*n*t)/T));
endfor

figure(1);
plot(t, res);
