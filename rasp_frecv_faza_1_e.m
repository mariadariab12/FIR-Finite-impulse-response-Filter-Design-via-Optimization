function [H_m1, H_m2, h_m1, h_m2] = rasp_frecv_faza_1_e(M, W, W_dsc, W_scz, A, A_dsc, A_scz, w, wp, ws, metoda, filtru)

    if metoda == 'LS'
        h_d = firls(M, W_dsc, A_dsc, 'h');
        h_s = firls(M, W_scz, A_scz, 'h');
        h_m1 = firls(M, W, A, 'h');
    elseif metoda == 'PM'
        h_d = firpm(M, W_dsc, A_dsc, 'h');
        h_s = firpm(M, W_scz, A_scz, 'h');
        h_m1 = firpm(M, W, A, 'h');
    end

    h_m2 = h_d - h_s;
    
    [H_m1, ~] = freqz(h_m1, 1, w');
    [H_d, ~] = freqz(h_d, 1, w');
    [H_s, ~] = freqz(h_s, 1, w');

    H_m2 = H_d - H_s;

    figure;
    sgtitle([filtru, ' ', metoda, ' Metoda 1 vs Metoda 2']);
    subplot(1, 3, 1);
    hold on
    plot(w/pi, abs(H_m1));
    plot(w/pi, abs(H_m2));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    if strcmp(filtru, 'FTB')
        line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
        line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
    end
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine'); 
    title(['Amp, M=', num2str(M+1)]);
    legend('Metoda 1', 'Metoda 2');
    hold off;
    
    subplot(1, 3, 2);
    hold on
    plot(w/pi, 20 * log10(abs(H_m1)));
    plot(w/pi, 20 * log10(abs(H_m2)));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    if strcmp(filtru, 'FTB')
        line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
        line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
    end
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine'); 
    title(['Amp dB, M=', num2str(M+1)]);
    legend('Metoda 1', 'Metoda 2');
    hold off;
    
    subplot(1, 3, 3);
    hold on
    plot(w/pi, unwrap(angle(H_m1)));
    plot(w/pi, unwrap(angle(H_m2)));
    y_limits = ylim;  
    y_min = y_limits(1);
    y_max = y_limits(2);
    line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    if strcmp(filtru, 'FTB')
        line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
        line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
    end
    xlabel('Frecvența normalizată');
    ylabel('Faza');
    title(['Faza, M=', num2str(M+1)]);
    legend('Metoda 1', 'Metoda 2');
    hold off;

    figure;
    hold on;
    stem(h_m1);
    stem(h_m2);
    ylabel('Secv pondere');
    title(['Secventa pondere, M=', num2str(M+1),' ', filtru, ' ', metoda, ' Metoda 1 vs Metoda 2']);
    legend('Metoda 1', 'Metoda 2');
    hold off;

    
    function [h_id, H_id_filtru] = filtru_ideal(M, W, w, filtru)
        H_ideal = exp(-1j * w' * M / 2);
        H_id_filtru = zeros(1, 5000);
        h_id_filtru = zeros(1, M);
        K = M/2;

        if startsWith(filtru, 'FTS')
            w_trecere = W(3);
            H_id_filtru(w >= w_trecere) = H_ideal(w >= w_trecere);
            h_id_filtru(floor(K)) = -1/(2*pi) * (1 - w_trecere);
            h_id_filtru(ceil(K)) = 1/(2*pi) * (1 - w_trecere);
        end

    end

end