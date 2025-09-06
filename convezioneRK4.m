close; clear; clc;

% RK4
% dPhi/dt+a*dPhi/dx=0

c = 0.5;
a = 2;
N = 40;
L = 2;
x = linspace(0,L,N);
h = x(2)-x(1);

T = 4;
Dt = c*2*h/a;
Nt = round(T/Dt);
t = linspace(0,T,Nt);

v = zeros(1, N); v(2)=1; v(end)=-1;
global A
A = -(a/(2*h))*gallery("circul",v);

Phi = sin(2*pi*x/L);
Phi = Phi';

for it = 1:Nt
    k1=k(Phi, it*Dt);       Phi1 = Phi+(Dt/2)*k1;
    k2=k(Phi1, it*Dt+Dt/2); Phi2 = Phi1+(Dt/2)*k2;
    k3=k(Phi2, it*Dt+Dt/2); Phi3 = Phi2+Dt*k3;
    k4 = k(Phi3, it*Dt+Dt);
    Phi = Phi+Dt*(k1/6+k2/3+k3/3+k4/6);
    plot(x, Phi, '-k'); axis([0,L,-1,1]); drawnow;
end

function f = k(Phi, ~)
    global A
    f = A*Phi;
end