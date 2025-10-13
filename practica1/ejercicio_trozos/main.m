clc;
clear all;
close all;

% Definición del intervalo de tiempo (ajustado a [-5, 5])
t = linspace(-5, 5, 1000);
T = 10;               % Periodo total (de -5 a 5)
w0 = 2*pi/T;

% Función definida a trozos
f = @(t) (-3).*(t < 0) + (3).*(t >= 0);
ft = f(t);

% Valores de N para ver la progresión
N_values = [1, 2, 3, 5, 10, 15, 50, 200];

for k = 1:length(N_values)
    N = N_values(k);
    approx = zeros(size(t));

    for n = -N:N
        if n == 0
            cn = 0;
        else
            % Coeficiente complejo de Fourier dado:
            cn = (3*(1 - (-1)^n)) / (pi * n * 1i);
        endif

        % Reconstrucción con e^(j n w0 t)
        approx += cn * exp(1i * n * w0 * t);
    endfor

    approx = real(approx);  % Parte real

    figure(k);
    plot(t, ft, 'LineWidth', 2); hold on;
    plot(t, approx, '--r', 'LineWidth', 1.5);
    grid on;
    hold off;
endfor

