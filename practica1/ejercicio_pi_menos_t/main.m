clc;
clear all;
close all;

t = linspace(-pi, pi, 1000);
T = 2*pi;
w0 = 2*pi/T;

% Función definida a trozos
f = @(t) (0).*(t < 0) + (pi - t).*(t >= 0);
ft = f(t);

% Valores de N para la progresión
N_values = [1, 2, 3, 5, 10, 15, 50, 200];

for k = 1:length(N_values)
    N = N_values(k);
    approx = zeros(size(t));

    for n = -N:N
        if n == 0
            cn = pi/4;  % c0
        else
            % Coeficiente de Fourier complejo para f(t)
            cn = (1./(2i*n)) + (( (-1)^n - 1 ) ./ (2*pi*(1i*n).^2));
        endif

        approx = approx + cn * exp(1i * n * w0 * t);
    endfor

    approx = real(approx);  % Parte real

    figure(k);
    plot(t, ft, 'LineWidth', 2);
    hold on;
    plot(t, approx, '--r', 'LineWidth', 1.5);
    grid on;
    title(['Aproximación de Fourier con N = ' num2str(N)]);
    xlabel('t'); ylabel('f(t)');
    legend('Función original','Serie de Fourier');
    hold off;
endfor

