clc;clear;
n=32;
h=pi/n;
t=-pi/2 + (.5:n-.5)*h;
[K,g,f]=shaw(n);

%% f µÄÍ¼Ïñ
% plot(t,f)
% xlabel('t'); ylabel('f')

randn('seed',41997);
e = 1e-3*randn(size(g)); g1 = g + e;
[U,s,V] = svd(K); s=diag(s);
subplot(2,1,1); picard(U,s,g);
subplot(2,1,2); picard(U,s,g1);
