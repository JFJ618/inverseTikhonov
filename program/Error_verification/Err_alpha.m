clc;clear;close all
n = 32; % 必须是偶数
h = pi/n;
t = -pi/2 + (.5:n-.5)*h;
[A,b,x]=shaw(n);
[U,s,V] = svd(A); s=diag(s);

delta = 1e-3;
b1 = b + delta;

k=1; m = 1:0.5:10;
for k = 1:length(m)
 alpha = 1/10^m(k);
 x_tikh = Tikhonov(U,s,V,b1,alpha);  % 含噪声的解
 Err(k) = norm(x_tikh-x); k=k+1;
end

plot(m,log(Err),'.-')
xlabel('-log(\alpha)'), ylabel('log(Err)')
