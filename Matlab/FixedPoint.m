%% Questa funzione calcola i punti fissi del sistema quando si impiega la funzione lineare a tratti
%Ci sono tre punti fissi
function FP = FixedPoint(a,b)
k=(b-a)/b;

FP1 = [0 0 0];   % primo punto fisso
FP2 = [ k 0 -k];   % secondo punto fisso
FP3 = [-k 0 k];   % terzo punto fisso
FP = [FP1; FP2; FP3];
end