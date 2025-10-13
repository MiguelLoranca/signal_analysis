clc;
clear all;
close all;

%t = linspace(-pi, pi);
t = -pi:0.1:pi;
an = 0;
a0 = 11;
res = ones(size(t)) * a0 / 2;

for n = 1:500
    bn = 5 / (pi * n) * (cos(n * pi) - 1);
    res = res + bn * sin(n * t);
endfor

figure(1)
plot(t, res)
