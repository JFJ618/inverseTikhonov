function x_tikh = Tikhonov(U,s,V,b,alpha)
if nargin < 1
    n = 32; % ±ØÐëÊÇÅ¼Êý
    [A,b]=shaw(n);
    [U,s,V] = svd(A); s=diag(s);
    alpha = 1e-5;
end
x_tikh = 0;
for i=1:length(b)
    qi = s(i)^2/(alpha+s(i)^2);
    x_tikh = x_tikh + qi*(U(:,i)'*b)/s(i)*V(:,i);    
end
