close; clear; clc;

Phi = zeros(1,12);

global m1 m2 m3
m1 = 1;
m2 = 2;
m3 = 1;

Phi0 = [-1,0,0,0.2,0,0,0,0,1,0,0,-0.2];

T = 3;
Dt = 0.03;
Nt = round(T/Dt);
t = linspace(0,T,Nt);

for it = 1:Nt
    [t, Phi] = ode45(@f, t, Phi0);
    plot(Phi(it,1),Phi(it,2),'r.','markersize',16); hold on 
    plot(Phi(it,5),Phi(it,6),'k.','markersize',16)
    plot(Phi(it,9),Phi(it,10),'g.','markersize',16)
    plot(Phi(1:it,1),Phi(1:it,2),'r',Phi(1:it,5),Phi(1:it,6),'k',Phi(1:it,9),Phi(1:it,10),'g')
    title(['Moto di tre masse. t = ',num2str(t(it))]);
    axis([-2.5 2.5 -1.5 2]);   axis square
    hold off;
    drawnow;
end

function dPhi = f(~,Phi)

global m1 m2 m3

dPhi(1:2,1) = Phi(3:4,1);
dPhi(3:4,1) = m2*((Phi(5:6,1)-Phi(1:2,1))/(norm(Phi(5:6,1)-Phi(1:2,1)))^3)+m3*((Phi(9:10,1)-Phi(1:2,1))/(norm(Phi(9:10,1)-Phi(1:2,1)))^3);
dPhi(5:6,1) = Phi(7:8,1);
dPhi(7:8,1) = m2*((Phi(1:2,1)-Phi(5:6,1))/(norm(Phi(1:2,1)-Phi(5:6,1)))^3)+m3*((Phi(9:10,1)-Phi(5:6,1))/(norm(Phi(9:10,1)-Phi(5:6,1)))^3);
dPhi(9:10,1) = Phi(11:12,1);
dPhi(11:12,1) = m2*((Phi(1:2,1)-Phi(9:10,1))/(norm(Phi(1:2,1)-Phi(9:10,1)))^3)+m3*((Phi(5:6,1)-Phi(9:10,1))/(norm(Phi(5:6,1)-Phi(9:10,1)))^3);
end
