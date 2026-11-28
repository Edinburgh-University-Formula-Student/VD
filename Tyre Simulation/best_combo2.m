function [alpha_best, gamma_best, Fy_max] = best_combo2(Fz, tire_pressure)
% INPUT : Fz = vertical load (N), tire_pressure (Pa)
% OUTPUT: alpha_best = ideal slip angle (deg)
%         gamma_best = ideal camber (deg)
%         Fy_max     = lateral force at that combo (N)

% x(1) = slip angle in deg, x(2) = camber in deg; converted to rad for your function
f = @(x) -Fy_Pure_Latd(Fz, deg2rad(x(1)), deg2rad(x(2)), tire_pressure);

x = fmincon(f, [6, -2], [], [], [], [], [0, -6], [15, 6]);

alpha_best = x(1);
gamma_best = x(2);
Fy_max = -f(x);
end