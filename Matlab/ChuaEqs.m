function dxdt=ChuaEqs(t,x, a,b,alpha,beta) %sostituire a e b con c0 e c1 nel caso di utilizzo della funzione cubica
% Equazioni differenziali circuito di Chua
% 
% 
% dx(1)/dt=alpha*(x(2)-h(x(1)));  % non lineare
% dx(2)/dt=x(1)-x(2)+x(3);       % Linere
% dx(3)/dt=-beta*x(2);           % Linere

%h=c0*x(1)+c1*x(1)^3;       %Funzione non lineare uniforme cubica come alternativa alla funzione lineare a tratti

%Funzione lineare a tratti
if x(1)>= 1 
h=b*x(1)+a-b;
end

if x(1)<= -1 
h=b*x(1)-a+b;
end

if (x(1)>= -1 && x(1)<= 1)
h=a*x(1);
end

%Equazioni Chua
dxdt=[alpha*(x(2)-h); x(1)-x(2)+x(3);-beta*x(2)];

end