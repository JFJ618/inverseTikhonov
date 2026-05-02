clc;clear;close all
n = 32; % 必须是偶数
h = pi/n;
t = -pi/2 + (.5:n-.5)*h;
[A,b,x]=shaw(n);
[U,s,V] = svd(A); s=diag(s);

delta = 1e-3;
b1 = b + delta;

m = 7;
alpha = 1/10^m;
x_tikh = Tikhonov(U,s,V,b1,alpha);  % 含噪声的解

plot(t,x,'.-',t,x_tikh,'-*r')
xlabel('t'), ylabel('x')
text(min(t),max(x),'\delta = 1e-3,  \alpha =  1.3006e-07')
