clc;
clear all;
close all;

t = -pi:0.01:pi;
an = 0;
a0 = 2 * pi;
res = ones(size(t)) * a0 / 2;

for n = 1:50
    bn = (2 / n) * (cos(n * pi));
    res = res + bn * sin(n * t);
endfor

figure(1);
plot(t, res);
