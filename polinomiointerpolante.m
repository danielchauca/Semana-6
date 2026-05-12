% --- MÉTODO POLINOMIO INTERPOLANTE DE NEWTON ---
x_pts = [1.5, 1.9, 2.1, 2.4, 2.6, 3.1];
y_pts = [1.0628, 1.3961, 1.5432, 1.7349, 1.8423, 2.0397];
xi = 2.25; 
n = length(x_pts);
D = zeros(n, n);
D(:,1) = y_pts';

for j = 2:n
    for i = 1:(n-j+1)
        D(i,j) = (D(i+1,j-1) - D(i,j-1)) / (x_pts(i+j-1) - x_pts(i));
    end
end

syms x;
poly = D(1,1);
termino = 1;
for j = 2:n
    termino = termino * (x - x_pts(j-1));
    poly = poly + D(1,j) * termino;
end

df = diff(poly, x);      % Primera derivada
ddf = diff(poly, x, 2);  % Segunda derivada

f_p_val = double(subs(df, x, xi));
f_pp_val = double(subs(ddf, x, xi));

fprintf('Utilizando Polinomio Interpolante de Newton de grado %d:\n', n-1);
fprintf('f''(%.2f) ≈ %.6f\n', xi, f_p_val);
fprintf('f''''(%.2f) ≈ %.6f\n', xi, f_pp_val);