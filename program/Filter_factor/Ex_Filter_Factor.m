clc;clear;close all
n = 32; % ±ØÐëÊÇÅ¼Êý
h = pi/n;
t = -pi/2 + (.5:n-.5)*h;
[A,b,x]=shaw(n);
[U,s,V] = svd(A); s=diag(s);

figure, x1=A\b;
plot(t,x,'.-b',t,x1,'r*-')
xlabel('t'), ylabel('x')
legend('Exact Solution','Direct Solution')

figure, x2=0;
for i=1:n
    x2 = x2+(U(:,i)'*b)/s(i)*V(:,i);
end
plot(t,x,'.-b',t,x2,'r*-')
xlabel('t'), ylabel('x')
legend('Exact Solution','Picard Solution Without Filtering')
    
figure, 
alpha = 1e-30;
x_tikh = 0;
for i=1:n
    qi = s(i)^2/(alpha+s(i)^2);
    x_tikh = x_tikh + qi*(U(:,i)'*b)/s(i)*V(:,i);    
end
plot(t,x,'.-b',t,x_tikh,'r*-')
xlabel('t'), ylabel('x')
text(-1.5,2,'\alpha = 1e-30')
legend('Exact Solution','Regularized Solution')

% figure, 
% alpha = 1e-20;
% x_alp = (A'*A+alpha*eye(n))\A'*b;
% plot(t,x,'.-b',t,x_alp,'r*-')
% xlabel('t'), ylabel('x')
% text(-1.5,2,'\alpha = 1e-4')
% legend('Exact Solution','Regularized Solution')


