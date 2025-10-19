function t_estim = estimation_t(E_estim,R_solution)

t_hat = E_estim*R_solution';

t_estim = [t_hat(3,2);-t_hat(3,1);t_hat(2,1)];

end

