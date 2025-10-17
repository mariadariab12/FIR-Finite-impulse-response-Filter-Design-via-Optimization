function [] = plotare_faza2(h, w, i, wp, ws, K, M, subpct)

    H = freqz(h, 1, w');
    [g_delay] = grpdelay(h, 1, w/pi, 'whole');

    subplot(3, 5, i);
    hold on
    plot(w/pi, 20*log(abs(H)));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine dB'); 

    if subpct == 'a'
        title(['Amp, K=', num2str(K)]);
    elseif subpct == 'b'
        title(['Amp, M=', num2str(M)]);
    end

    if i == 1
        legend('Amp dB', 'w trecere', 'w stopare');
    end

    hold off;

    subplot(3, 5, i+5);
    hold on
    plot(w/pi, g_delay);
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Intarzierea de grup'); 
    title('Intarzierea de grup');
    if i == 1
        legend('Intarzierea de grup', 'w trecere', 'w stopare');
    end
    hold off;

    subplot(3, 5, i+10);
    hold on
    stem(h);
    ylabel('Secventa pondere'); 
    title('Secventa pondere');
    hold off;
    
    
end