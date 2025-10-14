clc;
clear all;
close all;

t = linspace(-5, 5, 1000);
T = 10;
w0 = 2*pi/T;

f = @(t) (-3).*(t < 0) + (3).*(t >= 0);
ft = f(t);

N_values = [1, 2, 3, 5, 10, 15, 50, 200];

for k = 1:length(N_values)
    N = N_values(k);
    approx = zeros(size(t));

    for n = -N:N
        if n == 0
            cn = 0;
        else
            cn = (3*(1 - (-1)^n)) / (pi * n * 1i);
        endif

        approx += cn * exp(1i * n * w0 * t);
    endfor

    approx = real(approx);

    figure(k);
    plot(t, ft, 'LineWidth', 2); hold on;
    plot(t, approx, '--r', 'LineWidth', 1.5);
    grid on;
    hold off;
endfor

