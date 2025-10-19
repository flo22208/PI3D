function [t,R,P] = estimation_bonne_pose(t_4,R_4,P_4)

nb_points = size(P_4,2);
min_score=inf;
indice =0;
score = zeros(4,1);
for i=1:4
    t_tmp = t_4(:,i);
    R_tmp = R_4(:,:,i);
    P_tmp = P_4(:,:,i);

    Z1 = P_tmp(3,:);

    P_cam2 = R_tmp' * (P_tmp - repmat(t_tmp,1,nb_points));
    Z2 = P_cam2(3,:);

    score_tmp  = (sum((Z1 <= 0 | Z2 <= 0) ,2));

    score(i,:) = score_tmp;

end

[min_score,indices_selection] = min(score);

t = t_4(:,indices_selection);
R = R_4(:,:,indices_selection);
P = P_4(:,:,indices_selection);

score

"indice choisi"
indice
"nombre de points derriere"
min_score

end

