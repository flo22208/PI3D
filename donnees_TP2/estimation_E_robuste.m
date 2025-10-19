function [tirage_estim,E_estim] = estimation_E_robuste(q1,q2,K,p1_tilde,p2_tilde)

    mediane = 1000;
    e = 2*10^(-7);
    iteration = 0;

    while (mediane > e)
        tirage_estim = randperm(size(q1,2),8);
        q1_estim = q1(:,tirage_estim);
        q2_estim = q2(:,tirage_estim);

        % Estimation de E
        E_estim = estimation_E(q1_estim,q2_estim);

        D1 = E_estim' * q2;  
        D2 = E_estim  * q1;   

        num1 = D1(1,:).*q1(1,:) + D1(2,:).*q1(2,:) + D1(3,:);
        dist1 = (num1.^2) ./ (D1(1,:).^2 + D1(2,:).^2);

        num2 = D2(1,:).*q2(1,:) + D2(2,:).*q2(2,:) + D2(3,:);
        dist2 = (num2.^2) ./ (D2(1,:).^2 + D2(2,:).^2);

        A = [dist1, dist2];

        mediane = median(A);

        iteration = iteration + 1;
    end

    iteration
end
