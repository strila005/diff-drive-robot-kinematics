close
clear
clc

L = 0.2;        % m, rozchod kolies
r = 0.05;     % m, polomer kolesa
fi = 0;         %pociatocny uhol
% 
% t = [0 2 4 6 8 10];
% V_L = [2 2 2 2 2 2];     % rychlost laveho kolesa
% V_R = [2 2 2 2 2 2];     % rychlost praveho kolesa

% t = [0 5 10 15 20];                             %vektor casu
% V_L = [0.5 0.5 0.5 0.5 0.5];                % rychlost laveho kolesa
% V_R = [-0.5 -0.5 -0.5 -0.5 -0.5];       % rychlost praveho kolesa

t = [0 5 10 15 20];     %vektor casu
V_L = [2 -1 0 2 1];     % rychlost laveho kolesa
V_R = [2 1 0 2 1];     % rychlost praveho kolesa

% V_L = [2 -1 0 2 1];     % rychlost laveho kolesa
% V_R = [2 1 0 2 1];     % rychlost praveho kolesa
% V_L = [1 1 1 1 1];     % rychlost laveho kolesa
% V_R = [-1 -1 -1 -1 -1];     % rychlost praveho kolesa

V_T = (V_R + V_L) / 2;      % rychlost taziska

omega_t = (V_R - V_L) / L;      %uhlova rychlost taziska

%vypocet vektore zmeny casu
delta_td = diff(t);
delta_t = [2, delta_td];

cycle_length = length(delta_t); 

%pociatocne polohy taziska a kolies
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
  Vx = V_T(i)*cos(fi);
  Vy = V_T(i)*sin(fi);
  delta_x = Vx*delta_t(i);
  delta_y = Vy*delta_t(i);
  Xt(i+1) = Xt(i) + delta_x;
  Yt(i+1) = Yt(i) + delta_y;

  delta_xr = L/2*sin(fi);
  delta_yr = L/2*cos(fi);
  Xr(i+1) = Xt(i) + delta_xr+delta_x; %+
  Yr(i+1) = Yt(i) - delta_yr+delta_y; %-

  delta_xl = L/2*sin(fi);
  delta_yl = L/2*cos(fi);
  Xl(i+1) = Xt(i) - delta_xl+delta_x; %-
  Yl(i+1) = Yt(i) + delta_yl+delta_y; %+

  delta_fi = deg2rad(omega_t(i) * delta_t(i)); %zmena uhla 
  fi = fi + delta_fi;
end

%kreslenie trajektorii
figure(2); 
hold on
plot(Xt, Yt, 'r-o',  'LineWidth', 1.5);
plot(Xr, Yr, 'g-o', 'LineWidth', 1.5);
plot(Xl, Yl, 'b-o', 'LineWidth', 1.5);
xlabel('x');
ylabel('y');
title('Trajektorie kolies a taziska');
hold off

