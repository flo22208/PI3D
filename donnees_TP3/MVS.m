function z = MVS(I_ref_vect,M_ref,R_ref,t_ref,I_tem_vect,M_tem,R_tem,t_tem,K,valeurs_z)


[v,u] = find(M_ref);
P_pixel = [u';v';ones(1,length(u))];

q = inv(K)*P_pixel;
nb_cam = size(I_tem_vect,3);
nb_pixel = size(I_ref_vect,1);
reprojections = NaN(length(valeurs_z),2,nb_cam);
erreurs = NaN(length(valeurs_z),nb_cam);

it_temp =1;
for z=valeurs_z
    P_ref = z * q;
    P_monde = inv(R_ref)*(P_ref - t_ref);
    for k=1:nb_cam
        P_k = R_tem(:,:,k)*P_monde + t_tem(:,k);
        q_k = P_k/(P_k(3));
        p_k_tild = (K*q_k);
        j_k = round(p_k_tild(2));
        i_k = round(p_k_tild(1));
        if ((j_k>0) && (i_k>0) && (i_k<nb_pixel_y) && (j_k<nb_pixel_x)) 
            if (M_tem(j_k,i_k,k)==1)
                reprojections(it_temp,:,k) = [i_k j_k];
                erreurs(it_temp,k) = abs(I_ref(round(v_ref),round(u_ref)) - I_tem(j_k,i_k,k));
            end

        end


    end
    it_temp = it_temp+1;
end



end

