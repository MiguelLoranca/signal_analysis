x_axis = -0.5:0.001:0.5;
num_control1 = 76;
num_control2 = 66;

y_num_control1 = cos(num_control1.*x_axis);
figure(1);
plot(x_axis, y_num_control1);

y_num_control2 = cos(num_control2.*x_axis);
figure(2);
plot(x_axis, y_num_control2);

y_num_control_restados = cos(
  (num_control1 .- num_control2) .* x_axis
);
figure(3);
plot(x_axis, y_num_control_restados);

y_num_control_sumados = cos(
  (num_control1 .+ num_control2) .* x_axis
);
figure(4);
plot(x_axis, y_num_control_sumados);

y_num_control_mult = cos(
  (num_control1 .* num_control2) .* x_axis
);
figure(4);
plot(x_axis, y_num_control_mult);


