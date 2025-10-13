clc;
clear all;
close all;

t = -pi:0.01:pi;
T = 2*pi;
a0 = pi/4 - 3/2;
%an = ((500) / ((pi * n) ^ 2)) * (cos(pi*n));

res = ones(size(t)) * a0 / 2;

for n = 1:50
    an = (1 - ((-1)^n)) / (pi*n*n);
    bn = ( (3/(pi*n)) * (1 - ((-1)^n)) ) - ( ((-1)^n) / (n) );
    res = res + (an * cos((2*pi*n*t)/T)) + (bn * sin((2*pi*n*t)/T));
endfor

figure(1);
plot(t, res)
