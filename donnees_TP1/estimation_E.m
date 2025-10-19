function E_estim = estimation_E(q1_estim,q2_estim)

m = size(q1_estim,2);

A = zeros(m,9);
for i=1:m
    A(i,1:9) = kron(q1_estim(:,i)',q2_estim(:,i)');
    %A(i,9) = 1;
end

[V,D] = eig(A'*A);
[M,I] = min(diag(D));
E_estim = V(:,I);
E_estim = reshape(E_estim,[3,3]);
[U,S,V] = svd(E_estim);
E_estim = U*diag([1, 1, 0])*V';


end


function Ai = prod(q1,q2)

r1 = q1(1);
r2 = q2(1);
s1 = q1(1);
s2 = q2(1);
    

Ai = [r1*r2,s1*s2,r1,r2*s1,s2*s1,S1,r2,s1];

end

