close, clear, clc,

% Theta method 2D
N = 40;
theta = 0.5;
BC = 'D-D';

% mesh
L = -1;
R = 1;
x = linspace(L, R, N);
y = x;
h = x(2)-x(1);
hq = h*h;
G = numgrid('S', N); % griglia
M = -delsq(G);
ninc = length(M);
I = eye(ninc);

% grandezze fisiche
k = 1; % supposto costante
p = 3*ones(N);       % produzione
beta = 1; % lo assegno io così da avere Dt
Dt = (beta*hq)/k;
T = 1; % tempo finale
Nt = round(T/Dt); % numero di passi temporali

switch BC

    case 'D-D'  % Dirichlet sui lati

        Phi0 = zeros(N-2,N-2); % condizione iniziale
        Phi = Phi0; % inizializzo Phi
        Phi = reshape(Phi, [ninc, 1]);
        q = Dt*p(2:N-1,2:N-1);
        q = reshape (q, [(N-2)^2,1]);
        Phig = zeros(N);

        % operatori
        A = I - (beta*theta*M);
        B = I + (beta*(1-theta)*M);

        for t = 1:Nt
            Phi = A\(B*Phi + q);
            Phi = reshape(Phi, [N-2,N-2]);
            Phig = [ zeros(N-2,1), Phi, zeros(N-2,1)];
            Phig = [ zeros(1,N); Phig; zeros(1,N)];
            surfl(x, y, Phig); axis([L,R,L,R,-1,1]); drawnow;
            Phi = reshape(Phi, [(N-2)^2, 1]);
        end

end

