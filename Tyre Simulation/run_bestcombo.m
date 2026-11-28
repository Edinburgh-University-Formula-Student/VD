Fz = 1000;             % vertical load (N)  
tire_pressure = 83000;    % tire pressure (your function's units) 

[alpha, gamma, Fy] = best_combo2(Fz, tire_pressure);

fprintf('Load: %.0f N, pressure: %.1f\n', Fz, tire_pressure);
fprintf('Ideal slip angle: %.2f deg\n', alpha);
fprintf('Ideal camber:     %.2f deg\n', gamma);
fprintf('Max lateral force: %.0f N\n', Fy);