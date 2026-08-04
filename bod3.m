close
clear
clc

L = 0.2;        % m, rozchod kolies
r = 0.05;       % m, polomer kolesa

cycle_length = 12;

% Vsupne premenne 
R1 = 5;
R2 = 5;
L1 = 7;

omega_t = 1;    % rad/s, uhlova rychlost

% uhly pre tocenie
fi1 = pi/16;
fi2 = pi/16;
fi = [7*fi1 5*fi1 3*fi1 fi1 0 0 0 0 fi2 3*fi2 5*fi2 7*fi2];

% rychlosti taziska
V1 = omega_t*R1;
V2 = omega_t*R2;

V_T = [V1 V1 V1 V1 V1 V1 V1 V1 V2 V2 V2 V2];

% vypocet casu
d = R1*pi/8;
t1 = d/V1;
d2 = R2*pi/8;
t2 = L1/(4*V1);
t3 = d2/V2;

delta_t = [t1 t1 t1 t1 t2 t2 t2 t2 t3 t3 t3 t3];

%pociatocne polohy
Xt = zeros(1, cycle_length); 
Yt = zeros(1, cycle_length); 
Xt(1) = 0;
Yt(1) = 0;

Xr = zeros(1, cycle_length); 
Yr = zeros(1, cycle_length); 
Xr(1) = L/2;
Yr(1) = 0;

Xl = zeros(1, cycle_length); 
Yl = zeros(1, cycle_length); 
Xl(1) = -L/2;
Yl(1) = 0;

%vypocet poloh taziska a kolies v priebehu casu
for i = 1:cycle_length
  Vx = V_T(i)*cos(fi(i));
  Vy = V_T(i)*sin(fi(i));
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

