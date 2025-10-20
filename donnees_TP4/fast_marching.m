function z = fast_marching(calcules,proches,front,M_voisins,M_delta_z,z)


iteration=0;

while sum(proches)>0

    ind = find(proches);
    
    z_proches = z(ind);

    [~,ind_p_proches] = min(z_proches);

    ind_p_proches =  ind(ind_p_proches);

    calcules(ind_p_proches) = 1;
    proches(ind_p_proches) = 0;

    voisins_p = find(M_voisins(:,ind_p_proches));
    voisins_deja_dans_P = voisins_p(proches(voisins_p));
    
    %%% nouveau ++
	voisins_p_dix = voisins_p(calcules(voisins_p));	% Indices des voisins de p appartenant a C
    z(ind_p_proches) = min(z(voisins_p_dix) + M_delta_z(voisins_p_dix, ind_p_proches));
    

    nouveau = ~(proches(voisins_p)) &  ~(calcules(voisins_p));
    nouveau_proches = voisins_p(nouveau);
    proches(nouveau_proches) = 1;

    z(nouveau_proches) = z(ind_p_proches);

    z(voisins_deja_dans_P) = min(z(ind_p_proches)+ M_delta_z(voisins_deja_dans_P, ind_p_proches),z(voisins_deja_dans_P));
    iteration

    if mod(iteration,100)==0
        % Affichage du front initial :
        front_mat = front;
        front_mat(proches) = 1;
        front_mat(calcules) = 0;
        imshow(front_mat,'InitialMagnification','fit');
        drawnow;
    end



    iteration = iteration+1;
end







end

