function [t_4,R_4] = estimation_4_poses(E_estim)

% dimension de sortie 3*4 3*3*4
[U,S,V] = svd(E_estim);

W = [0,-1,0;1,0,0;0,0,1];


t_4 = zeros(3,4);
t_4(:,1) = U(:,3);
t_4(:,2) = -U(:,3);
t_4(:,3) = -U(:,3);
t_4(:,4) = +U(:,3);

R_4 = zeros(3,3,4);
R_4(:,:,1) = U*W'*V';
R_4(:,:,2) = U*W'*V';
R_4(:,:,3) = U*W*V';
R_4(:,:,4) = U*W*V';

for i=1:4
    if det(R_4(:,:,i))<0
        R_4(:,:,i) =-R_4(:,:,i);
    end
end


end

