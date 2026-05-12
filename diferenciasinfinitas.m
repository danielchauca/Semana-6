f = @(x) exp(x);           
x0 = 2;                    
valor_exacto = exp(2);     

h_vals = [0.5; 0.1; 0.05; 0.01; 0.005; 0.01]; 

fprintf('--- ERROR EN LA PRIMERA DERIVADA f''(2) ---\n');
fprintf('%-10s | %-20s | %-20s\n', 'h', '6-digit precision', '8-digit precision');
fprintf('-------------------------------------------------------------\n');

for i = 1:length(h_vals)
    h = h_vals(i);
    
    f_prime_num = (f(x0 + h) - f(x0 - h)) / (2 * h);
    
    error_val = abs(valor_exacto - f_prime_num);
    
    fprintf('%-10.3f | %-20.6e | %-20.8e\n', h, error_val, error_val);
end

fprintf('\n--- ERROR EN LA SEGUNDA DERIVADA f''''(2) ---\n');
fprintf('%-10s | %-20s | %-20s\n', 'h', '6-digit precision', '8-digit precision');
fprintf('-------------------------------------------------------------\n');

for i = 1:length(h_vals)
    h = h_vals(i);
    
    f_double_prime_num = (f(x0 + h) - 2*f(x0) + f(x0 - h)) / (h^2);

    error_val = abs(valor_exacto - f_double_prime_num);
    
    fprintf('%-10.3f | %-20.6e | %-20.8e\n', h, error_val, error_val);
end