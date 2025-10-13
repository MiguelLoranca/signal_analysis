clc;
clear all;
close all;

t = linspace(-pi, pi, 1000);
T = 2*pi;
w0 = 2*pi/T;

f = @(t) t;   % Original function f(t) = t
ft = f(t);

N_values = [1, 3, 5, 10, 20, 50, 100, 200];

for k = 1:length(N_values)
    N = N_values(k);
    approx = zeros(size(t));

    for n = -N:N
        if n == 0
            cn = 0;
        else
            % Correct Fourier coefficient for f(t) = t
            % c_n = (1/T) * ∫ f(t) e^(-j n w0 t) dt = i * (-1)^n / n
            cn = (1i * ((-1)^n)) / n;
        endif

        % Correct reconstruction: exp(j*n*w0*t)
        approx += cn * exp(1i * n * w0 * t);
    endfor

    approx = real(approx);

    figure(k);
    plot(t, ft, 'LineWidth', 2);
    hold on;
    plot(t, approx, '--r', 'LineWidth', 1.5);
    grid on;
    hold off;
endfor

