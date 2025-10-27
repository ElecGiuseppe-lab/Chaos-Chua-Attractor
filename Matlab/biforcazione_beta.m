%% Diagramma di biforcazione del sistema di Chua della variabile di stato x(t) al variare di beta

clc; clear all; 


alpha = 9;
c0 = -1/6;
c1 = 1/16; 
global beta; 
beta_range = 14:0.01:30;                 % range beta
k = 0; tspan = 0:0.05:400;
xmax = [];                   % A matrix for storing the sorted value of x1
for beta = beta_range 
    j = 1; k = k + 1;
    f = @(t,x) [alpha*(x(2)- c1*x(1)^3-c0*x(1)); x(1)-x(2)+x(3);-beta*x(2)]; % Chua system con h=c0*x(1)+c1*x(1)^3
    x0 = [0.1 0.1 0.1];                    % condizione iniziale sistema di Chua
    [t,x] = ode45(f,tspan,x0);
    count = find(t>100);   %%% remove transition
    x = x(count,:); 
    j = 1; 
    n = length(x(:,1));    % find the length of vector x1(x in our problem)
    for i=2 : n-1 
        % check for the max value in 1st column of sol matrix
        if (x(i-1,1)+eps) < x(i,1) && x(i,1) > (x(i+1,1)+eps)
            xmax(k,j)=x(i,1); % Sorting the values of x1 in increasing order
            j=j+1; 
        end 
    end 
   
    if j>1 
        plot(beta,xmax(k,1:j-1),'k.');   %%% ,'MarkerSize',1.5
    end 
    hold on; 
    index(k)=j-1; 
end 
xlabel('\beta');
xlim tight;
ylim([1.6 2.2])
ylabel('x max'); 
title('Diagramma di biforcazione per \beta'); 