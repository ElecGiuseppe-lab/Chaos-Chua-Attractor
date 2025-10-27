%% Chua Simulazione e Plotting
%Utilizzare c0 e c1 al posto di a e b se viene impiegata la funzione cubica h=c0*x(1)+c1*x(1)^3
clc
clear all
close all

%Parametri
%c0 = -1/6;
%c1 = 1/16;
a = -1/7;
b = 2/7;
alpha = 9;
beta = 14.35;
ts=[0 100];

%Funzioni
x0= [0.1 0.1 0.1]; %condizione iniziale (punto di partenza della traiettoria)
options = odeset('MaxStep',0.001*abs(0-ts(2)), 'RelTol',10^-9);
[t,y] = ode45(@ChuaEqs,ts,x0,options,a,b,alpha,beta);
FP = FixedPoint(a,b);     % funzione che restituisce i punti di equilibrio del sistema

% Plot-3D attrattore Chua
figure(1)
plot3(y(:,1),y(:,2),y(:,3))
xlabel('x(t)'); ylabel('y(t)'); zlabel('z(t)');
title(sprintf('Attrattore di Chua\n\\alpha = %.2f, \\beta = %.2f & a = %.2f, b = %.2f',alpha,beta,a,b),'FontSize',10);
hold on
plot3(FP(1,1),FP(1,2),FP(1,3),'r*');   % plot 1st punto fisso
hold on
plot3(FP(2,1),FP(2,2),FP(2,3),'r*');   % plot 2st punto fisso
hold on
plot3(FP(3,1),FP(3,2),FP(3,3),'r*');   % plot 3st punto fisso
legend('Traiettoria','Punti fissi');

% Plot-2D attrattore Chua
figure(2)
subplot(1,3,1), plot(y(:,1),y(:,2))  %proiezione x-y
set(gcf,'Position',[50 600 800 300])
xlabel('x(t)'); ylabel('y(t)');
subplot(1,3,2), plot(y(:,2),y(:,3))  %proiezione y-z
xlabel('y(t)'); ylabel('z(t)');
subplot(1,3,3), plot(y(:,1),y(:,3))  %proiezione x-z
xlabel('y(t)'); ylabel('z(t)');
sgtitle(sprintf('Proiezioni con \\alpha = %.2f, \\beta = %.2f & a = %.2f, b = %.2f',alpha,beta,a,b),'FontSize',10,'FontWeight','bold');

% Plot variabili di stato (analisi del comportamento dell'orbita in 1-D per
% verificare se é convergente (l'attrattore é un punto fisso), periodico
% (l'attrattore é un ciclo limite) o aperiodico ((l'attrattore é una struttura complessa)
figure(3)
subplot(3,1,1), plot(t,y(:,1))
set(gcf,'Position',[1300 450 600 450])
xlabel('tempo'); ylabel('x(t)');
subplot(3,1,2), plot(t,y(:,2))
xlabel('tempo'); ylabel('y(t)');
subplot(3,1,3), plot(t,y(:,3))
xlabel('tempo'); ylabel('z(t)');
sgtitle('Oscillazioni variabili di stato','FontSize',10,'FontWeight','bold');