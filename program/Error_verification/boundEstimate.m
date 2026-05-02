clc;clear;close all
n = 32; % 必须是偶数
h = pi/n;
t = -pi/2 + (.5:n-.5)*h;
[A,b,x]=shaw(n);
format long
%% 正则化参数
A1=A'; b1=x;
[U1,s1,V1] = svd(A1); s1=diag(s1);
alp  = 1e-19;
y_bar = Tikhonov(U1,s1,V1,b1,alp);      
E = norm(y_bar)
delta  = 1e-5; % 误差水平
alpha = delta/E  % 估计的正则化参数

%% 数值解
[U,s,V] = svd(A); s=diag(s);
b_del=b+delta;
x_tikh = Tikhonov(U,s,V,b_del,alpha);  % 含噪声的解
plot(t,x,'.-',t,x_tikh,'-*r')
xlabel('t'), ylabel('x')
legend('x^{+}','x_{\alpha}^{\delta}')
text(min(t),max(x),'\delta = 1e-3,  \alpha =  1.4003e-06')

Err_est = 1/2*sqrt(E*delta) %估计的误差界
Err = norm(x_tikh-x) % 数值误差

