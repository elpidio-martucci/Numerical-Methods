clc, clear, close all,

% mesh uniforme
N = 10;
L = 0;
R = 2;
x = linspace(L, R, N);
h = x(2) - x(1);
xg = linspace (L, R, 100);

% parametri fisici
p = x.*0.3;
k = 0.5*x; %.*sin(x);

pg = xg.*0.3;
kg = 0.5*(xg);%.*sin(xg);

plot(xg, pg, "-r", xg, kg, "-black");
legend("Produzione", "Diffusività");
hold on

% costruzione operatore
A = zeros(N-2);
kp = 0.3*(x+(h/2)); % k(i+1/2)
km = 0.3*(x-(h/2)); % k(i-1/2)
q = zeros(1, N-2);
    for i = 2:N-3
        A(i,i-1:i+1) = (1/h^2)*[km(i), km(i)+kp(i), kp(i)];
        q(i) = p(i);
    end

% BC alla Dirichlet
    PhiL = 1;
    PhiR = 2;
    q(1) = p(1) + k(1)*(PhiL/h^2);
    q(end) = p(end) + k(end)*(PhiR/h^2);
    A(1,1:2) = (1/h^2)*[km(1)+kp(1), kp(1)];
    A(end,end-1:end) = (1/h^2)*[km(end), km(end)+kp(end)];


% risoluzione sistema
q = q';
Phi = A\q;
Phi = [PhiL; Phi; PhiR];

% grafica

plot(xg, pg, "-r", xg, kg, "-blue", x, Phi, "o black", MarkerSize=5);
legend("Produzione", "Diffusività", "Grandezza Phi");

