function z = lax_friedrichs(z_k_moins_1,I,masque)


% ind = find(masque);
% s = size(z_k_moins_1);
% [x,y] = ind2sub(s,ind);

% decaler droite, gauche, haut ,bas
% [x_bas,y_bas] = decalage(x,y,-1,0);
% [x_haut,y_haut] = decalage(x,y,1,0);
% [x_droite,y_droite] = decalage(x,y,0,1);
% [x_gauche,y_gauche] = decalage(x,y,0,-1);
% 
% 
% 
% z_k_moins_1_bas = reshape(z_k_moins_1(x_bas,y_bas),s(1),s(2));
% z_k_moins_1_haut = reshape(z_k_moins_1(x_haut,y_haut),s);
% z_k_moins_1_gauche = reshape(z_k_moins_1(x_gauche,y_gauche),s);
% z_k_moins_1_droite = reshape(z_k_moins_1(x_droite,y_droite),s);


% z_k_moins_1_gauche = circshift(z_k_moins_1, [-1 0]);
% z_k_moins_1_droite = circshift(z_k_moins_1, [1 0]);
% z_k_moins_1_bas = circshift(z_k_moins_1, [0 -1]);
% z_k_moins_1_haut =  circshift(z_k_moins_1, [0 1]);
% 
% 
a = 0.5;
I_vct = I(:);
% 
% fij= sqrt((max(I_vct)./max(I,0.1)).^2-1);
% 
% d_i =(z_k_moins_1_droite-z_k_moins_1_gauche)/2;
% d_j = (z_k_moins_1_haut-z_k_moins_1_bas)/2;
% derv = sqrt((d_i).^2+(d_j).^2);
z = z_k_moins_1;
% z_tmp = (z_k_moins_1_droite+z_k_moins_1_gauche+z_k_moins_1_haut+z_k_moins_1_bas)/4 + a *(fij+derv);
% z(masque) = z_tmp(masque);
 I_max = max(I(:));
 I_limit = max(I, 0.1);
 f = sqrt((I_max ./ I_limit).^2 - 1);

z_i_moins_1 = circshift(z_k_moins_1, [-1 0]);
z_i_plus_1 = circshift(z_k_moins_1, [1 0]);
z_j_moins_1 = circshift(z_k_moins_1, [0 -1]);
z_j_plus_1 =  circshift(z_k_moins_1, [0 1]);

somme = (z_i_moins_1 + z_i_plus_1 + z_j_moins_1 + z_j_plus_1)/4;
dzdi = (z_i_plus_1 - z_i_moins_1)/2;
dzdj = (z_j_plus_1 - z_j_moins_1)/2;

new_z = somme + a * (f - sqrt(dzdj.^2 + dzdi.^2));
z(masque) = new_z(masque);


end


function [x,y]= decalage(x_i,y_i,dx,dy)
    
x = x_i +dx;
y = y_i +dy;

    
end