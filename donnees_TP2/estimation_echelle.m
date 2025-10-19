function alpha_i = estimation_echelle(t_i,R_i,P_i_moins_1,q2_i)

r = q2_i(1,:);
s = q2_i(2,:);
mat_droite = R_i*P_i_moins_1;

a = [(r*t_i(3)-t_i(1))';(s*t_i(3) - t_i(2))'];

b = [(mat_droite(1,:)  - r.*mat_droite(3,:))'; (mat_droite(2,:) - s.*mat_droite(3,:))'];

alpha_i = a\b;




end

