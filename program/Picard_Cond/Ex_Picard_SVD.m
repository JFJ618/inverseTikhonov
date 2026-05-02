clc;clear;close all
n=32; % 必须是偶数
[A,b,x]=shaw(n);
randn('seed',41997);
e = 1e-3*randn(size(b)); b1 = b + e;
[U,s,V] = svd(A); s=diag(s);
figure, picard(U,s,b);  % 不含噪声
figure, picard(U,s,b1); % 加噪声
