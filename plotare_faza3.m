function [] = plotare_faza3(w, M_vect, h1, h2, wp, ws, filtru)

    N_vect = [250 500 1000];
    coef_vect = [1/4 1/2 3/4];
    
    nr_fig = 1;
    for N = N_vect
        for coef = coef_vect
    
            figure(nr_fig);
            hold on;
            
            figure(nr_fig+1);
            hold on;
            
            figure(nr_fig+2);
            hold on;
            
            i = 1;
    
            for M = M_vect
    
                K = M * coef;
                metoda = ['K=', num2str(K)];
    
                figure(nr_fig);
                plotare_matrice_3_8(M-1, i, h1, w, wp, ws, metoda, filtru);
                sgtitle(['Raspuns frecventa, wp, ws, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
            
                figure(nr_fig+1);
                plotare_matrice_3_8(M-1, i, h2, w, pi-ws, pi-wp, metoda, filtru);
                sgtitle(['Raspuns frecventa, pi-ws, pi-wp, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
    
                figure(nr_fig+2);
                plotare_matrice_8_2(M-1, i, h1, h2, metoda);
                sgtitle(['Comparatie secvente pondere, N=', num2str(N), ' ', 'K=', num2str(coef), '*M'], 'FontSize', 12);
            
                i = i + 1;
            end
            nr_fig = nr_fig + 3;
        end
    end

end