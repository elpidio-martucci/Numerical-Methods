%mo mettici la neumann

close all; clc; clear;
% vedi delsq e numgrid, e anche reshape
%genero mesh unif. e quadrato
N = 20;
L = 1;
x = linspace(0,L,N);
y = x;
h = x(2) - x(1);
hq = h*h;
G=numgrid('S', N);
% numero incognite, mettere : rende G vettore
Ninc = max(G(:));
% termine noto nel sist. lin.
   q = -ones(Ninc, 1);

% boundary cond. su derivate prime
% funzione diff

% risolviamo Poisson, su p.ti interni
Lap = -delsq(G)/hq;
Phi = Lap\q;

   PHI = reshape(Phi, N-2, N-2);
surf(PHI); shading interp; hold on;
contour3(PHI, 10, 'k'); axis square;

% nota come non ci sono estremi relativi thm media