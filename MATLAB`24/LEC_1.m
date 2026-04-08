%%sinusoidal function


Am=2;
fm=1e3;
Nd=5001;
ts=0;
te=5e-3;
tstep=(te-ts)/Nd;

t=ts:tstep:te;
g1=Am*sin(2*pi*fm*t);
g2=Am*cos(2*pi*fm*t);
figure;
plot(t,g1,'r');
grid on
hold on
title('sinusoidal function');
plot(t,g2,'b');

%% unit step function in discrete time function
N=10;
n=-N:N;
u_n=[zeros(1,N) ones(1,N+1)];
figure;

stem(n,u_n,'r');
ylim([-2 2])
grid on 
xlim([-15 15])

%% arbitrary discrete time signal
N=10;
n= -N:N;
Ns=-2;
Ne=3;

x=[1 0 3 -2 4 6];
x_n=[zeros(1,Ns+N) x zeros(1,N-Ne)];
stem(n,x_n);
