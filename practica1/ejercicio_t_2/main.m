clc;
clear all;
close all;

t = linspace(-pi, pi, 1000);
T = 2*pi;
w0 = 2*pi/T;

f = @(t) t.^2;   % Nueva función f(t) = t^2
ft = f(t);

N_values = [1, 2, 3, 4, 5, 6, 7, 50];

for k = 1:length(N_values)
    N = N_values(k);
    approx = zeros(size(t));

    for n = -N:N
        if n == 0
            cn = (pi^2)/3;   % c0 = π²/3
        else
            cn = (-2 * (-1)^n) / ((1i * n)^2);  % cn = (-2 * (-1)^n) / (i n)^2
        endif

        approx += cn * exp(1i * n * w0 * t);
    endfor

    approx = real(approx);  % Se toma la parte real

    figure(k);
    plot(t, ft, 'LineWidth', 2);
    hold on;
    plot(t, approx, '--r', 'LineWidth', 1.5);
    grid on;
    title(['Aproximación con N = ', num2str(N)]);
    hold off;
endfor

