%Definizione del sistema di Chua e sua linearizzazione
function f=Chua_ext(t,X)
% Equazioni differenziali circuito di Chua
% 
% 
% dx(1)/dt=alpha*(x(2)-h(x(1)));  % non lineare
% dx(2)/dt=x(1)-x(2)+x(3);       % Linere
% dx(3)/dt=-beta*x(2);           % Linere


%Parametri
a = -1/7;
b = 2/7;
alpha = 9;
beta = 14.35;

x=X(1); y=X(2); z=X(3);

if X(1)>= 1 
h=b*X(1)+a-b;
c=b;
end

if X(1)<= -1 
h=b*X(1)-a+b;
c=b;
end

if (X(1)>= -1 && X(1)<= 1)
h=a*X(1);
c=a;
end

Y= [X(4), X(7), X(10);
    X(5), X(8), X(11);
    X(6), X(9), X(12)];
f=zeros(9,1);

%equazioni Chua
f=[alpha*(y-h); x-y+z; -beta*y];


%Linearized system
 Jac=[-alpha*c, alpha,     0;
         1,    -1,    1;
           0,     -beta, 0];
  
%Variational equation   
f(4:12)=Jac*Y;