function [] = comparare_2_rasp_frecv(M, H1, H2, w, wp, ws)
    
    H_dB1 = 20 * log10(abs(H1));
    H_dB2 = 20 * log10(abs(H2));

    subplot(1, 3, 1);
    hold on;
    plot(w/pi, abs(H1));
    plot(w/pi, abs(H2));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine'); 
    title(['Amp, M=', num2str(M+1)]);
    legend('Amp1', 'Amp2', 'w trecere', 'w stopare');
    hold off;
    
    subplot(1, 3, 2);
    hold on;
    plot(w/pi, H_dB1);
    plot(w/pi, H_dB2);
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine dB'); 
    title(['Amp dB, M=', num2str(M+1)]);
    legend('Amp dB 1', 'Amp dB 2', 'w trecere', 'w stopare');
    hold off;
    
    subplot(1, 3, 3);
    hold on;
    plot(w/pi, unwrap(angle(H1)));
    plot(w/pi, unwrap(angle(H2)));
    y_limits = ylim;  
    y_min = y_limits(1);
    y_max = y_limits(2);
    line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Faza');
    title(['Faza, M=', num2str(M+1)]);
    legend('Faza 1', 'Faza 2', 'w trecere', 'w stopare');
    hold off;

end