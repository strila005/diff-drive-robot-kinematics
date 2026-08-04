close
clear
clc

L = 0.2;        % m, rozchod kolies
r = 0.05;       % m, polomer kolesa

cycle_length = 28;
sq_size = 5;      %dlzka strany stvorca
R = 0.1;                 %polomer kruha tocenia

l1 = sq_size - R;
l2 = sq_size - 2*R;
l3 = l2;
l4 = l1;
L1 = l1/4;
L2 = l2/4;
L3 = l3/4;
L4 = l4/4;

omega_t = 1;    % rad/s, uhlova rychlosti

%uhly pre tocenie
fi_r = pi/16; 
fi = [0 0 0 0 fi_r 3*fi_r 5*fi_r 7*fi_r pi/2 pi/2 pi/2 pi/2 9*fi_r 11*fi_r 13*fi_r 15*fi_r pi pi pi pi 17*fi_r 19*fi_r 21*fi_r 23*fi_r 3*pi/2 3*pi/2 3*pi/2 3*pi/2];

%rychlost taziska
V_T = omega_t*R;

%vypocitanie casu
t1 = L1/V_T;

d = R*pi/8;
t2 = d/V_T;

t3 = L2/V_T;
t4 = L3/V_T;
t5 = L4/V_T;
delta_t = [t1 t1 t1 t1 t2 t2 t2 t2 t3 t3 t3 t3 t2 t2 t2 t2 t4 t4 t4 t4 t2 t2 t2 t2 t5 t5 t5 t5];

%pociatocne polohy
Xt = zeros(1, cycle_length); 
Yt = zeros(1, cycle_length); 
Xt(1) = 0;
Yt(1) = 0;

Xr = zeros(1, cycle_length); 
Yr = zeros(1, cycle_length); 
Xr(1) = 0;
Yr(1) = -L/2;

Xl = zeros(1, cycle_length); 
Yl = zeros(1, cycle_length); 
Xl(1) = 0;
Yl(1) = L/2;

%vypocet poloh taziska a kolies v priebehu casu
for i = 1:cycle_length
  Vx = V_T*cos(fi(i));
  Vy = V_T*sin(fi(i));
  delta_x = Vx*delta_t(i);
  delta_y = Vy*delta_t(i);
  Xt(i+1) = Xt(i) + delta_x;
  Yt(i+1) = Yt(i) + delta_y;

  delta_xr = L/2*sin(fi(i));
  delta_yr = L/2*cos(fi(i));
  Xr(i+1) = Xt(i) + delta_xr+delta_x; %+
  Yr(i+1) = Yt(i) - delta_yr+delta_y; %-

  delta_xl = L/2*sin(fi(i));
  delta_yl = L/2*cos(fi(i));
  Xl(i+1) = Xt(i) - delta_xl+delta_x; %-
  Yl(i+1) = Yt(i) + delta_yl+delta_y; %+
end

%kreslenie trajektorii
figure(2);
hold on
plot(Xt, Yt, 'r-o');
plot(Xr, Yr, 'g-o', 'LineWidth', 1.5);
plot(Xl, Yl, 'b-o', 'LineWidth', 1.5);
xlabel('x');
ylabel('y');
title('Stvorec');
hold off

