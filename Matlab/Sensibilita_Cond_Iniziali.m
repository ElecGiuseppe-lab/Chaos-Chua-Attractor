%% Sensibilitá alle condizioni iniziali (traiettorie che partono da posizioni vicine divergono esponenzialmente)
% alpha e beta sono i parametri del sistema di Chua
%a e b sono i parametri della funzione lineare a tratti
% x0 and x1 sono condizioni iniziali differenti
% t0 and tf sono, rispettivamente, tempo iniziale e finale, mentre p rappresenta il passo

clc 
clear all
close all

alpha = 9; beta = 14.35; a = -1/7; b = 2/7; t0 = 0; tf = 50; p = 0.05;
tspan = t0:p:tf;      % intervallo di tempo per ode45()


x0 = [0.1; 0.1; 0.1];    % prima condizione iniziale
x1 = [0.2; 0.2; 0.2];   % seconda condizione iniziale
options = odeset('MaxStep',0.001*abs(0-tspan(2)), 'RelTol',10^-9);
[t1,x] = ode45(@ChuaEqs,tspan,x0,options,a,b,alpha,beta);
[t2,xx] = ode45(@ChuaEqs,tspan,x1,options,a,b,alpha,beta);

figure(1)
set(gcf,'Position',[100 100 500 500])
%variabile di stato x(t)
subplot(3,1,1), plot(t1,x(:,1),'-.b','MarkerSize',2);
hold on
plot(t2,xx(:,1),'-r','LineWidth',1);
xlabel('tempo'); ylabel('x(t)');
lgd=legend(sprintf('I.C.1',x0),...
    sprintf('I.C.2',x1));
lgd.FontSize = 5.8;

%variabile di stato y(t)
subplot(3,1,2), plot(t1,x(:,2),'-.b','MarkerSize',2);
hold on
plot(t2,xx(:,2),'-r','LineWidth',1);
xlabel('tempo'); ylabel('y(t)');
lgd=legend(sprintf('I.C.1',x0),...
    sprintf('I.C.2',x1));
lgd.FontSize = 5.8;

%variabile di stato z(t)
subplot(3,1,3), plot(t1,x(:,3),'-.b','MarkerSize',2);
hold on
plot(t2,xx(:,3),'-r','LineWidth',1);
xlabel('tempo'); ylabel('z(t)');
lgd=legend(sprintf('I.C.1',x0),...
    sprintf('I.C.2',x1));
lgd.FontSize = 5.8;
sgtitle('Sensibilitá alle condizioni iniziali','FontSize',10,'FontWeight','bold');