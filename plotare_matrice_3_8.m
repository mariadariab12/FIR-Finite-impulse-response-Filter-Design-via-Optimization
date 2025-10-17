%
%	Fisier plotare_matrice_3_8.M
%
%	Functie: plotare_matrice_3_8
%
%	Synopsis: [] = plotare_matrice_3_8(M, i, h, w, wp, ws, metoda, filtru)
%
%	Inputs: M   = ordinul filtrului 
%           i   = indicele lui M din vectorul din care este extras
%           h   = secventa pondere
%	        w_p = limita superioară relativă a benzii de trecere
%	        w_s = limita inferioară relativă a benzii de oprire
%           metoda = 'LS' sau 'PM' sau ['K=', num2str(K)] - pentru Faza 3
%           filtru = 'FTJ' sau 'FTS' sau 'FTB'
%
%	Autor: Maria Daria BALAUCA
%	Creata: 3 Ian 2025        


function [] = plotare_matrice_3_8(M, i, h, w, wp, ws, metoda, filtru)
    
    [H, ~] = freqz(h, 1, w');
    H_dB = 20 * log10(abs(H));

    subplot(3, 8, i);
    hold on;
    plot(w/pi, abs(H));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine'); 
    title(['Amp, ',metoda,', M=', num2str(M+1)]);
    if i == 1
        if strcmp(filtru, 'FTJ')
            legend('Amp', 'w trecere', 'w stopare');
        elseif strcmp(filtru, 'FTS')
            legend('Amp', 'w stopare', 'w trecere');
        elseif strcmp(filtru, 'FTB')
            legend('Amp', 'w stopare 1', 'w trecere 1');
        end
    end
    hold off;
    
    subplot(3, 8, i+8);
    hold on;
    plot(w/pi, H_dB);
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine dB'); 
    title(['Amp dB, ',metoda,', M=', num2str(M+1)]);
    if i == 1
        if strcmp(filtru, 'FTJ')
            legend('Amp dB', 'w trecere', 'w stopare');
        elseif strcmp(filtru, 'FTS')
            legend('Amp dB', 'w stopare', 'w trecere');
        elseif strcmp(filtru, 'FTB')
            legend('Amp dB', 'w stopare 1', 'w trecere 1');
        end
    end
    hold off;
    
    subplot(3, 8, i+16);
    hold on;
    plot(w/pi, unwrap(angle(H)));
    y_limits = ylim;  
    y_min = y_limits(1);
    y_max = y_limits(2);
    line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Faza');
    title(['Faza, ',metoda,' M=', num2str(M+1)]);
    if i == 1
        if strcmp(filtru, 'FTJ')
            legend('Faza', 'w trecere', 'w stopare');
        elseif strcmp(filtru, 'FTS')
            legend('Faza', 'w stopare', 'w trecere');
        elseif strcmp(filtru, 'FTB')
            legend('Faza', 'w stopare 1', 'w trecere 1');
        end
    end
    hold off;

end