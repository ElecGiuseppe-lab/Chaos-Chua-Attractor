%% Diagramma degli esponenti di Lyapunov
clc
clear all
close all

[T,Res]=lyapunov(3,@Chua_ext,@ode45,0,0.5,200,[0.1 0.1 0.1],10);
plot(T,Res)
title(sprintf('Evoluzione esponenti di Lyapunov con \\alpha= 9 '),'FontSize',10,'FontWeight','bold');
xlabel('Tempo'); ylabel('Esponenti di Lyapunov');
lgdstr1 = sprintf('\\lambda_1= %.3f', Res(400,1));
lgdstr2 = sprintf('\\lambda_2= %.3f',Res(400,2));
lgdstr3 = sprintf('\\lambda_3= %.3f',Res(400,3));
legend(lgdstr1,lgdstr2,lgdstr3)