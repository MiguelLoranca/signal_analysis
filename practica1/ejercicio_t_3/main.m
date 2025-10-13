clc;
clear all;
close all;

t = linspace(-pi, pi, 1000);
T = 2*pi;
w0 = 2*pi/T;

f = @(t) t.^3;   % Nueva función f(t) = t^3
ft = f(t);

N_values = [1, 2, 3, 5, 10, 15, 50, 200];

for k = 1:length(N_values)
    N = N_values(k);
    approx = zeros(size(t));

    for n = -N:N
        if n == 0
            cn = 0;
        else
            % Coeficiente de Fourier complejo para f(t) = t^3
            cn = 1i * (-1)^n * (pi^2 * n^2 - 6) / (n^3);
        endif

        approx = approx + cn * exp(1i * n * w0 * t);
    endfor

    approx = real(approx);  % Tomamos la parte real

    figure(k);
    plot(t, ft, 'LineWidth', 2);
    hold on;
    plot(t, approx, '--r', 'LineWidth', 1.5);
    grid on;
    hold off;
endfor

