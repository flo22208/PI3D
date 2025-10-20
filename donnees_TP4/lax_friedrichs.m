function z = lax_friedrichs(z_k_moins_1,I,masque)


    a = 0.5;
    I_vct = I(:);
    
    z = z_k_moins_1;
    
    I_max = max(I(:));
    I_limit = max(I, 0.1);
    f = sqrt((I_max ./ I_limit).^2 - 1);

    z_i_moins_1 = [z_k_moins_1(2:end,:);z_k_moins_1(end,:)];
    z_i_plus_1 = [z_k_moins_1(1,:);z_k_moins_1(1:end-1,:)];
    z_j_moins_1 = [z_k_moins_1(:,2:end),z_k_moins_1(:,end)];
    z_j_plus_1 =  [z_k_moins_1(:,1),z_k_moins_1(:,1:end-1)];
    
    somme = (z_i_moins_1 + z_i_plus_1 + z_j_moins_1 + z_j_plus_1)/4;
    dzdi = (z_i_plus_1 - z_i_moins_1)/2;
    dzdj = (z_j_plus_1 - z_j_moins_1)/2;
    
    new_z = somme + a * (f - sqrt(dzdj.^2 + dzdi.^2));
    z(masque) = new_z(masque);


end
