%
%	Fisier plotare_matrice_8_2.M
%
%	Functie: plotare_matrice_8_2
%
%	Synopsis: [] = plotare_matrice_8_2(M, i, h1, h2, metoda)
%
%	Inputs: M   = ordinul filtrului 
%           i   = indicele lui M din vectorul din care este extras
%           h1   = secventa pondere 1
%           h2   = secventa pondere 2
%           metoda = 'LS' sau 'PM' sau ['K=', num2str(K)] - pentru Faza 3
%
%	Autor: Maria Daria BALAUCA
%	Creata: 3 Ian 2025        

function [] = plotare_matrice_8_2(M, i, h1, h2, metoda)

    subplot(8, 2, 2*i-1);
    stem(h1);
    ylabel('Secv pond'); 
    title(['wp, ws, ',metoda,' M=', num2str(M+1)]);

    subplot(8, 2, 2*i);
    stem(h2);
    ylabel('Secv pond'); 
    title(['pi-wp, pi-ws, ',metoda,' M=', num2str(M+1)]);

end