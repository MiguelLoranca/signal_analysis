tiempo_total = 1;
t = 0 : 0.0005: tiempo_total;

#########################################################
#                 grafica 1 -> 100 hz                   #
#########################################################
frec_grafica1 = 100;
y_grafica1 = cos(2 * pi * frec_grafica1 * t);
figure(1);
plot(t, y_grafica1);
xlabel('Tiempo en segs');
ylabel('Amplitud');

#########################################################
#                 grafica 2 -> 20 hz                    #
#########################################################
frec_grafica2 = 20;
y_grafica2 = cos(2 * pi * frec_grafica2 * t);
figure(2);
plot(t, y_grafica2);
xlabel('Tiempo en segs');
ylabel('Amplitud');

#########################################################
#                 grafica 3 -> 5 hz                    #
#########################################################
frec_grafica3 = 5;
y_grafica3 = cos(2 * pi * frec_grafica3 * t);
figure(3);
plot(t, y_grafica3);
xlabel('Tiempo en segs');
ylabel('Amplitud');

#########################################################
#              grafica 4 -> 5 hz + 100 hz               #
#########################################################
t_grafica4 = 0 : 0.0005 : 0.2;
y_grafica4 = cos(2 * pi * frec_grafica1 * t_grafica4) + cos(2 * pi * frec_grafica3 * t_grafica4);
figure(4);
plot(t_grafica4, y_grafica4);
xlabel('Tiempo en segs');
ylabel('Amplitud');

#########################################################
#              grafica 4 -> 20 hz + 5 hz                #
#########################################################
t_grafica5 = 0 : 0.0005 : 0.2;
y_grafica5 = cos(2 * pi * frec_grafica2 * t_grafica5) + cos(2 * pi * frec_grafica1 * t_grafica5);
figure(5);
plot(t_grafica5, y_grafica5);
xlabel('Tiempo en segs');
ylabel('Amplitud');

