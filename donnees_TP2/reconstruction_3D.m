function P = reconstruction_3D(q1,q2,t_estim,R_solution)

nb_paires = size(q1,2);
P =zeros(3,nb_paires);



for i=1:nb_paires
    A = [-R_solution*q1(:,i),q2(:,i)];
    B = t_estim;
    
    Z = A\B;
    z1 = Z(1);
    z2 = Z(2);
    P(:,i) = (1/2) * (z2 * q2(:,i)+z1*R_solution*q1(:,i)+t_estim);

end

end

