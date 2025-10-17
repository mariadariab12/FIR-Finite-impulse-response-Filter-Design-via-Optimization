function [H_ls, H_pm, RLS, RPM] = rasp_frecv_ls_pm(h_ls, h_pm, w, M, wp, ws, subpunct)

    H_ls = freqz(h_ls, 1, w');
    H_pm = freqz(h_pm, 1, w');

    H_ls_dB = 20 * log10(abs(H_ls));
    H_pm_dB = 20 * log10(abs(H_pm));

    ALS = -max(abs(H_ls_dB(w > ws)));
    APM = -max(abs(H_pm_dB(w > ws)));

    RLS = raport_disp(H_ls, w, M, wp, ws);
    RPM = raport_disp(H_pm, w, M, wp, ws);

    subplot(1, 3, 1);
    hold on
    plot(w/pi, abs(H_ls));
    plot(w/pi, abs(H_pm));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine'); 
    title(['Amp, M=', num2str(M+1)]);
    legend('LS', 'PM');
    hold off;
    
    subplot(1, 3, 2);
    hold on
    plot(w/pi, 20 * log10(abs(H_ls)));
    plot(w/pi, 20 * log10(abs(H_pm)));
    line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Amplitudine'); 
    if subpunct == 'c'
        title({['ALS=', num2str(ALS), ' dB', '   APM=', num2str(APM), ' dB'], ['Amp dB, M=', num2str(M+1)]});
    elseif subpunct == 'd'
        title({['RLS=', num2str(RLS), '   RPM=', num2str(RPM)], ['Amp dB, M=', num2str(M+1)]});
    end
    legend('LS', 'PM');
    hold off;
    
    subplot(1, 3, 3);
    hold on
    plot(w/pi, unwrap(angle(H_ls)));
    plot(w/pi, unwrap(angle(H_pm)));
    y_limits = ylim;  
    y_min = y_limits(1);
    y_max = y_limits(2);
    line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
    line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
    xlabel('Frecvența normalizată');
    ylabel('Faza');
    title(['Faza, M=', num2str(M+1)]);
    legend('LS', 'PM');
    hold off;

    function [raport] = raport_disp(H, w, M, wp, ws)

        Hd = exp(-1j * w' * M / 2);
    
        error_trecere = Hd(w <= wp) - H(w <= wp);
        error_stop = 0 - H(w >= ws);
    
        disp_err_trecere = var(error_trecere);
        disp_err_stop = var(error_stop);
    
        raport = disp_err_stop/disp_err_trecere;

    end
    
end