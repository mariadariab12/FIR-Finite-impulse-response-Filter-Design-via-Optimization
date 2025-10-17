%% PROIECT Maria Daria BALAUCA, grupa 333AB - ng = 1, ns = 12 %% 
ng = 1;
ns = 12;
%% FAZA 1 %%
[wp, ws, M_vect] = PS_PRJ_2_Faza_1ab(ng,ns);
M_vect = M_vect - 1;
%% a 
w = linspace(0, pi, 5000);
filtru = 'FTJ';

W1 = [0 wp ws pi]/pi;
W2 = [0 pi-ws pi-wp pi]/pi;

A = [1 1 0 0];

figure(1);
hold on;
sgtitle('Raspuns frecventa, LS, wp, ws');

figure(2);
hold on;
sgtitle('Raspuns frecventa, LS, pi-ws, pi-wp');

figure(3);
hold on;
sgtitle('Comparatie secvente pondere, LS', 'FontSize', 12);

i = 1;

metoda = 'LS';

for M = M_vect

    figure(1);
    h1 = firls(M, W1, A);
    plotare_matrice_3_8(M, i, h1, w, wp, ws, metoda, filtru);

    figure(2);
    h2 = firls(M, W2, A);
    plotare_matrice_3_8(M, i, h2, w, pi-ws, pi-wp, metoda, filtru);

    figure(3);
    plotare_matrice_8_2(M, i, h1, h2, metoda);

    i = i + 1;
end

%% b

w = linspace(0, pi, 5000);

W1 = [0 wp ws pi]/pi;
W2 = [0 pi-ws pi-wp pi]/pi;

A = [1 1 0 0];

figure(1);
hold on;
sgtitle('Raspuns frecventa, PM, wp, ws');

figure(2);
hold on;
sgtitle('Raspuns frecventa, PM, pi-ws, pi-wp');

figure(3);
hold on;
sgtitle('Comparatie secvente pondere, PM', 'FontSize', 12);

i = 1;

metoda = 'PM';

for M = M_vect

    figure(1);
    h1 = firpm(M, W1, A);
    plotare_matrice_3_8(M, i, h1, w, wp, ws, metoda, filtru);

    figure(2);
    h2 = firpm(M, W2, A);
    plotare_matrice_3_8(M, i, h2, w, pi-ws, pi-wp, metoda, filtru);

    figure(3);
    plotare_matrice_8_2(M, i, h1, h2, metoda);

    i = i + 1;
end

%% c
M = PS_PRJ_2_Faza_1c(ng,ns);
M = M-1;
%%
subpunct = 'c';

w = linspace(0, pi, 5000);

W1 = [0 wp ws pi]/pi;
W2 = [0 pi-ws pi-wp pi]/pi;

A = [1 1 0 0];

h1_ls = firls(M, W1, A);
h1_pm = firpm(M, W1, A);

h2_ls = firls(M, W2, A);
h2_pm = firpm(M, W2, A);

figure;
sgtitle('Comparare FTJ proiectat cu LS vs PM -> wp, ws', 'FontSize', 12);
[~, ~, ~, ~] = rasp_frecv_ls_pm(h1_ls, h1_pm, w, M, wp, ws, subpunct);

figure;
sgtitle('Comparare FTJ proiectat cu LS vs PM -> pi-ws, pi-wp', 'FontSize', 12);
[~, ~, ~, ~] = rasp_frecv_ls_pm(h2_ls, h2_pm, w, M, pi-ws, pi-wp, subpunct);

%% d
ps = PS_PRJ_2_Faza_1d(ng,ns);
%%
subpunct = 'd';

w = linspace(0, pi, 5000);

W1 = [0 wp ws pi]/pi;
W2 = [0 pi-ws pi-wp pi]/pi;

A = [1 1 0 0];
ponderi = [1 ps];

h1_ls = firls(M, W1, A);
h1_pm = firpm(M, W1, A);

figure(1);
sgtitle('Comparatie LS vs PM fara ponderi - wp, ws');
[H_ls1, H_pm1, RLS1, RPM1] = rasp_frecv_ls_pm(h1_ls, h1_pm, w, M, wp, ws, subpunct);

h1_ls_pond = firls(M, W1, A, ponderi);
h1_pm_pond = firpm(M, W1, A, ponderi);

figure(2);
sgtitle('Comparatie LS vs PM cu ponderi - wp, ws');
[H_ls1_pond, H_pm1_pond, RLS1_pond, RPM1_pond] = rasp_frecv_ls_pm(h1_ls_pond, h1_pm_pond, w, M, wp, ws, subpunct);

h2_ls = firls(M, W2, A);
h2_pm = firpm(M, W2, A);

figure(3);
sgtitle('Comparatie LS vs PM fara ponderi - pi-ws, pi-wp');
[H_ls2, H_pm2, RLS2, RPM2] = rasp_frecv_ls_pm(h2_ls, h2_pm, w, M, pi-ws, pi-wp, subpunct);

h2_ls_pond = firls(M, W2, A, ponderi);
h2_pm_pond = firpm(M, W2, A, ponderi);

figure(4);
sgtitle('Comparatie LS vs PM cu ponderi - pi-ws, pi-wp');
[H_ls2_pond, H_pm2_pond, RLS2_pond, RPM2_pond] = rasp_frecv_ls_pm(h2_ls_pond, h2_pm_pond, w, M, pi-ws, pi-wp, subpunct);

%% Comparatie cu vs fara ponderi
figure;
sgtitle({'LS - fara vs cu ponderi - wp, ws', ['RLS fara ponderi=', num2str(RLS1), ' RLS cu ponderi=', num2str(RLS1_pond)]});
comparare_2_rasp_frecv(M, H_ls1, H_ls1_pond, w, wp, ws);

figure;
sgtitle({'LS - fara vs cu ponderi - pi-ws, pi-wp', ['RLS fara ponderi=', num2str(RLS2), ' RLS cu ponderi=', num2str(RLS2_pond)]});
comparare_2_rasp_frecv(M, H_ls2, H_ls2_pond, w, pi-ws, pi-wp);

figure;
sgtitle({'PM - fara vs cu ponderi - wp, ws', ['RLS fara ponderi=', num2str(RPM1), ' RLS cu ponderi=', num2str(RPM1_pond)]});
comparare_2_rasp_frecv(M, H_pm1, H_pm1_pond, w, wp, ws);

figure;
sgtitle({'LS - fara vs cu ponderi - wp, ws', ['RLS fara ponderi=', num2str(RPM2), ' RLS cu ponderi=', num2str(RPM2_pond)]});
comparare_2_rasp_frecv(M, H_pm2, H_pm2_pond, w, pi-ws, pi-wp);


%% e
% !! Pentru a obţine secvenţele pondere ale filtrelor ideale, trebuie folosită TCFD inversă
% Deduceţi expresiile acestora cu creionul pe hîrtie, mai intîi.
M = 20;
M = M - 1;
w = linspace(0, pi, 5000);
%% FTS
A = [0 0 1 1];
A_dsc = [1 1];
A_scz = [1 1 0 0];

%% FTS LS wp, ws
W1 = [0 wp ws pi]/pi;
W1_dsc = [0 pi]/pi;
W1_scz = [0 wp ws pi]/pi;

metoda = 'LS';
filtru = 'FTS - wp, ws';

[H_m1_fts_ls1, H_m2_fts_ls1, h_m1_fts_ls1, h_m2_fts_ls1] = rasp_frecv_faza_1_e(M, W1, W1_dsc, W1_scz, A, A_dsc, A_scz, w, wp, ws, metoda, filtru);

%% FTS LS pi-ws, pi-wp
W2 = [0 pi-ws pi-wp pi]/pi;
W2_dsc = [0 pi]/pi;
W2_scz = [0 pi-ws pi-wp pi]/pi;

metoda = 'LS';
filtru = 'FTS - pi-ws, pi-wp';

[H_m1_fts_ls2, H_m2_fts_ls2, h_m1_fts_ls2, h_m2_fts_ls2] = rasp_frecv_faza_1_e(M, W2, W2_dsc, W2_scz, A, A_dsc, A_scz, w, pi-ws, pi-wp, metoda, filtru);

%% FTS PM wp, ws
metoda = 'PM';
filtru = 'FTS - wp, ws';

[H_m1_fts_pm1, H_m2_fts_pm1, h_m1_fts_pm1, h_m2_fts_pm1] = rasp_frecv_faza_1_e(M, W1, W1_dsc, W1_scz, A, A_dsc, A_scz, w, wp, ws, metoda, filtru);

%% FTS PM pi-ws, pi-wp
metoda = 'PM';
filtru = 'FTS - pi-ws, pi-wp';

[H_m1_fts_pm2, H_m2_fts_pm2, h_m1_fts_pm2, h_m2_fts_pm2] = rasp_frecv_faza_1_e(M, W2, W2_dsc, W2_scz, A, A_dsc, A_scz, w, pi-ws, pi-wp, metoda, filtru);

%% FTB
w = linspace(0, pi, 5000);

W = [0 wp ws pi-ws pi-wp pi]/pi;
[W, ~] = sort(W); 

A = [0 0 1 1 0 0];

[w1, w2, w3, w4] = deal(W(2), W(3), W(4), W(5));

W_dsc = [0 w1 w4 pi]/pi;
W_scz = [0 w2 w3 pi]/pi;

A_dsc_scz = [1 1 0 0];

%% FTB LS wp, ws
metoda = 'LS';
filtru = 'FTB';

[H_m1_ftb_ls, H_m2_ftb_ls, h_m1_ftb_ls, h_m2_ftb_ls] = rasp_frecv_faza_1_e(M, W, W_dsc, W_scz, A, A_dsc_scz, A_dsc_scz, w, wp, ws, metoda, filtru);

%% FTB PM wp, ws
metoda = 'PM';
filtru = 'FTB';

[H_m1_ftb_pm, H_m2_ftb_pm, h_m1_ftb_pm, h_m2_ftb_pm] = rasp_frecv_faza_1_e(M, W, W_dsc, W_scz, A, A_dsc_scz, A_dsc_scz, w, wp, ws, metoda, filtru);

%% Distanta euclidiana amplitudine

dist_euclidiana_ftj_ls1 = abs(norm(H_m1_fts_ls1 - H_m2_fts_ls1))
dist_euclidiana_ftj_ls2 = abs(norm(H_m1_fts_ls2 - H_m2_fts_ls2))
dist_euclidiana_ftj_pm1 = abs(norm(H_m1_fts_pm1 - H_m2_fts_pm1))
dist_euclidiana_ftj_pm2 = abs(norm(H_m1_fts_pm1 - H_m2_fts_pm1))

dist_euclidiana_ftb_ls = abs(norm(H_m1_ftb_ls - H_m2_ftb_ls))
dist_euclidiana_ftb_pm = abs(norm(H_m1_ftb_pm - H_m2_ftb_pm))

%% Distanta euclidiana secvente pondere

dist_euclidiana_ftj_ls1_h = abs(norm(h_m1_fts_ls1 - h_m2_fts_ls1))
dist_euclidiana_ftj_ls2_h = abs(norm(h_m1_fts_ls2 - h_m2_fts_ls2))
dist_euclidiana_ftj_pm1_h = abs(norm(h_m1_fts_pm1 - h_m2_fts_pm1))
dist_euclidiana_ftj_pm2_h = abs(norm(h_m1_fts_pm1 - h_m2_fts_pm1))

dist_euclidiana_ftb_ls_h = abs(norm(h_m1_ftb_ls - h_m2_ftb_ls))
dist_euclidiana_ftb_pm_h = abs(norm(h_m1_ftb_pm - h_m2_ftb_pm))

%% Norme filtru oprimal vs raspunsul ideal in frecventa FTS
M = 19;
H_id = exp(-1j * w' * M / 2);

H_id_fts = zeros(1, 5000);
H_id_fts(w >= ws) = H_id(w >= ws);

[H_m1_fts, H_m2_fts, h_m1_fts, h_m2_fts] = rasp_frecv_faza_1_e(M, W1, W1_dsc, W1_scz, A, A_dsc, A_scz, w, wp, ws, metoda, filtru);
%%
figure;
sgtitle([filtru, ' ', metoda, ' Metoda 1 vs Metoda 2']);
hold on
plot(w/pi, abs(H_m1_fts));
plot(w/pi, abs(H_m2_fts));
plot(w/pi, abs(H_id_fts));
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
if strcmp(filtru, 'FTB')
    line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
    line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
end
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp, M=', num2str(M+1)]);
legend('Metoda 1', 'Metoda 2', 'Ideal');
hold off;

%%
M = 20;
H_ideal = exp(-1j * w' * M / 2);
H_id_filtru = zeros(1, 5000);
H_id_filtru(w >= ws) = H_ideal(w >= ws);
H = H_id_filtru;
h = real(ifft([H, conj(H(end-1:-1:2))])); % Reconstrucția simetrică pentru IDFT
h = h(1:M);
stem(h)

%%
M = 20;
H_ideal = exp(-1j * w' * M / 2);
H_id_filtru = zeros(1, 5000);
H_id_filtru(w <= wp) = H_ideal(w <= wp);
H = H_id_filtru;
h = real(ifft([H, conj(H(end-1:-1:2))])); % Reconstrucția simetrică pentru IDFT
h = h(1:M);
figure;
stem(h)

%% FAZA 2 %%
%% a
subpct = 'a';
M = 20;
K_vect = [5 7 10 13 15];

w = linspace(-pi, pi, 5000);

figure(1);
sgtitle(['Filtre optimale obtinute cu functia firls FTJ c, wp, ws, M=', num2str(M)]);

i = 1;
for K = K_vect
    h = firls_FTJ_c(M, wp/pi, ws/pi, K);
    plotare_faza2(h, w, i, wp, ws, K, M, subpct);
    i = i+1;
end

figure;
sgtitle(['Filtre optimale obtinute cu functia firls FTJ c, pi-ws, pi-wp, M=', num2str(M)]);
i = 1;
for K = K_vect
    h = firls_FTJ_c(M, (pi-ws)/pi, (pi-wp)/pi, K);
    plotare_faza2(h, w, i, (pi-ws), (pi-wp), K, M, subpct);
    i = i+1;
end



%% b
[~, ~, M_vect] = PS_PRJ_2_Faza_1ab(ng,ns);
M_vect = M_vect - 1;
%%
w = linspace(-pi, pi, 5000);

figure(1);
sgtitle('Filtre optimale obtinute cu functia firlsFTJc si performanata lor relativa, wp, ws mai mare', 'Fontsize', 12);

figure(2);
sgtitle('Filtre optimale obtinute cu functia firlsFTJc si performanata lor relativa, pi-ws, pi-wp; ws mai mare', 'Fontsize', 12);

figure(3);
sgtitle('Secvente pondere Filtre optimale obtinute cu functia firlsFTJc, cu ws mai mare', 'Fontsize', 10);

ws1 = 1.534;

i = 1;
for M = M_vect
    K = M/2;

    figure(1);
    [h1, pr1] = firls_FTJ_c_perf(M, wp/pi, ws1/pi, K);
    plotare_matrice_3_8(M, i, h1, w, wp, ws1, '', '');

    axes_handle = subplot(3, 8, i);

    current_title = get(get(axes_handle, 'Title'), 'String');
    new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
    title(axes_handle, new_title);

    figure(2);
    [h2, pr2] = firls_FTJ_c_perf(M, (pi-ws1)/pi, (pi-wp)/pi, K);
    plotare_matrice_3_8(M, i, h2, w, pi-ws1, pi-wp, '', '');

    axes_handle = subplot(3, 8, i);
    current_title = get(get(axes_handle, 'Title'), 'String');
    new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
    title(axes_handle, new_title);

    figure(3);
    plotare_matrice_8_2(M, i, h1, h2, '');

    i = i+1;
end

%% c
[~, ~, M_vect] = PS_PRJ_2_Faza_1ab(ng,ns);
M_vect = M_vect - 1;
%% FTS
filtru = 'FTS';
w = linspace(0, pi, 5000);

figure(1);
sgtitle('FTS - wp, ws');

figure(2);
sgtitle('FTS - pi-ws, pi-wp');

figure(3);
sgtitle('Secventa pondere FTS', 'Fontsize', 12);

i = 1;
for M = M_vect
    K = M/2;

    figure(1);
    [h1, pr1] = firls_FTS_c(M, wp/pi, ws/pi, K);
    plotare_matrice_3_8(M-1, i, h1, w, wp, ws, '', filtru);

    axes_handle = subplot(3, 8, i);

    current_title = get(get(axes_handle, 'Title'), 'String');
    new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
    title(axes_handle, new_title);

    figure(2);
    [h2, pr2] = firls_FTS_c(M, (pi-ws)/pi, (pi-wp)/pi, K);
    plotare_matrice_3_8(M-1, i, h2, w, pi-ws, pi-wp, '', filtru);

    axes_handle = subplot(3, 8, i);
    current_title = get(get(axes_handle, 'Title'), 'String');
    new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
    title(axes_handle, new_title);

    figure(3);
    plotare_matrice_8_2(M-1, i, h1, h2, '');

    i = i+1;
end

%% Comparatie cu Faza 1 e

M = 20;
%%
K = M/2;

[h_fts1, ~] = firls_FTS_c(M, wp/pi, ws/pi, K);
H_fts1 = freqz(h_fts1, 1, w');

figure;

subplot(1, 3, 1);
hold on
plot(w/pi, abs(H_m1_fts_ls1));
plot(w/pi, abs(H_m2_fts_ls1));
plot(w/pi, abs(H_fts1));
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTS');
hold off;

subplot(1, 3, 2);
hold on
plot(w/pi, 20 * log(abs(H_m1_fts_ls1)));
plot(w/pi, 20 * log(abs(H_m2_fts_ls1)));
plot(w/pi, 20 * log(abs(H_fts1)));
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp dB, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTS');
hold off;

subplot(1, 3, 3);
hold on
plot(w/pi, unwrap(angle(H_m1_fts_ls1)));
plot(w/pi, unwrap(angle(H_m2_fts_ls1)));
plot(w/pi, unwrap(angle(H_fts1)));
y_limits = ylim;  
y_min = y_limits(1);
y_max = y_limits(2);
line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Faza');
title(['Faza, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTS');
hold off;

sgtitle('Comparare Metode cu functia FTS c, wp, ws');

diferenta1_met1_fts = norm(H_fts1) - norm(H_m1_fts_ls1)
diferenta1_met2_fts = norm(H_fts1) - norm(H_m2_fts_ls1)

diferenta1_met1_fts_h = norm(h_fts1) - norm(h_m1_fts_ls1)
diferenta1_met2_fts_h = norm(h_fts1) - norm(h_m2_fts_ls1)
%%

[h_fts2, ~] = firls_FTS_c(M, (pi-ws)/pi, (pi-wp)/pi, K);
H_fts2 = freqz(h_fts2, 1, w');

figure;

subplot(1, 3, 1);
hold on
plot(w/pi, abs(H_m1_fts_ls2));
plot(w/pi, abs(H_m2_fts_ls2));
plot(w/pi, abs(H_fts2));
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTS');
hold off;

subplot(1, 3, 2);
hold on
plot(w/pi, 20 * log(abs(H_m1_fts_ls2)));
plot(w/pi, 20 * log(abs(H_m2_fts_ls2)));
plot(w/pi, 20 * log(abs(H_fts2)));
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp dB, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTS');
hold off;

subplot(1, 3, 3);
hold on
plot(w/pi, unwrap(angle(H_m1_fts_ls2)));
plot(w/pi, unwrap(angle(H_m2_fts_ls2)));
plot(w/pi, unwrap(angle(H_fts2)));
y_limits = ylim;  
y_min = y_limits(1);
y_max = y_limits(2);
line([(pi-ws)/pi (pi-ws)/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Faza');
title(['Faza, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTS');
hold off;

sgtitle('Comparare Metode cu functia FTS c, pi-ws, pi-wp');

diferenta2_met1_fts = norm(H_fts2) - norm(H_m1_fts_ls2)
diferenta2_met2_fts = norm(H_fts2) - norm(H_m2_fts_ls2)

diferenta2_met1_fts_h = norm(h_fts2) - norm(h_m1_fts_ls2)
diferenta2_met2_fts_h = norm(h_fts2) - norm(h_m2_fts_ls2)


%% FTB
filtru = 'FTB';
w = linspace(0, pi, 5000);

figure(1);
sgtitle('FTB - wp, ws');

figure(3);
sgtitle('Secventa pondere FTB', 'Fontsize', 12);

i = 1;
for M = M_vect
    K = M/2;

    figure(1);
    [h1, pr] = firls_FTB_c(M, wp/pi, ws/pi, K);
    plotare_matrice_3_8(M, i, h1, w, wp, ws, '', filtru);

    axes_handle = subplot(3, 8, i);
    current_title = get(get(axes_handle, 'Title'), 'String');
    new_title = {current_title, ['Perf rel: ', num2str(pr), '%']};
    title(axes_handle, new_title);

    figure(3);
    plotare_matrice_8_2(M, i, h1, h2, '');

    i = i+1;
end

% %
% M = 96;
% K = M/2;
% 
% h = firls_FTS_c(M, wp/pi, ws/pi, K);
% [H, ~] = freqz(h, 1, w');
% 
% figure;
% plot(w/pi, abs(H));

%% Comparatie FTB cu Faza 1 e

M = 20;
K = M/2;

[h_ftb, ~] = firls_FTB_c(M, wp/pi, ws/pi, K);
H_ftb = freqz(h_ftb, 1, w');

figure;

subplot(1, 3, 1);
hold on
plot(w/pi, abs(H_m1_ftb_ls));
plot(w/pi, abs(H_m2_ftb_ls));
plot(w/pi, abs(H_ftb));
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTB');
hold off;

subplot(1, 3, 2);
hold on
plot(w/pi, 20 * log(abs(H_m1_ftb_ls)));
plot(w/pi, 20 * log(abs(H_m2_ftb_ls)));
plot(w/pi, 20 * log(abs(H_ftb)));
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp dB, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTB');
hold off;

subplot(1, 3, 3);
hold on
plot(w/pi, unwrap(angle(H_m1_ftb_ls)));
plot(w/pi, unwrap(angle(H_m2_ftb_ls)));
plot(w/pi, unwrap(angle(H_ftb)));
y_limits = ylim;  
y_min = y_limits(1);
y_max = y_limits(2);
line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Faza');
title(['Faza, M=', num2str(M)]);
legend('Metoda 1', 'Metoda 2', 'Functia FTB');
hold off;

sgtitle('Comparare Metode cu functia FTB c');

diferenta_met1_ftb = norm(H_ftb) - norm(H_m1_ftb_ls)
diferenta_met2_ftb = norm(H_ftb) - norm(H_m2_ftb_ls)

diferenta_met1_ftb_h = norm(h_ftb) - norm(h_m1_ftb_ls)
diferenta_met2_ftb_h = norm(h_ftb) - norm(h_m2_ftb_ls)

%% Faza 3

% w = linspace(0, pi, 5000);
% M = 80;
% K = M/2;
% 
% R = zeros(M, M);
% r = zeros(M, 1);
% N = 500;
% 
% np = floor(wp * N / pi);
% ns = ceil(ws * N / pi);
% 
% 
% for i = 1:M
%     for j = 1:M 
%         R(i, j) = sum_cos(0, np, i, j, N) + sum_cos(ns, N, i, j, N);
%     end
% 
%     r(i) = sum_cos(0, np, K, i, N);
% end
% 
% h = R\r;
% 
% figure;
% stem(h);
% 
% figure;
% [H, ~] = freqz(h, 1, w');
% 
% figure;
% plot(w/pi, abs(H));
% figure;
% plot(w/pi, 20*log10(abs(H)));
% 
% n = 0:N-1;
% wn_vect = n*pi/N;
% H_disc = fft(h, N);
% H_disc = H_disc(1:N);
% 
% figure;
% stem(wn_vect, abs(H_disc), 'filled');
% 
% 
% 
% function sum = sum_cos(n_begin, n_end, a, b, N)
% 
%     sum = 0;
% 
%     for n = n_begin : n_end
%         wn = n*pi/N;
%         sum = sum + cos((a-b) * wn);
%     end
% 
% end


%% Faza 3

%% FTJ
w = linspace(0, pi, 5000);
filtru = 'FTJ';
N_vect = [250 500 1000];
coef_vect = [1/4 1/2 3/4];
% N_vect = [1000];
% coef_vect = [1/2];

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
            [h1, pr1] = PFO_2CD_FTJ(M, K, N, wp, ws);
            plotare_matrice_3_8(M-1, i, h1, w, wp, ws, metoda, filtru);
            sgtitle(['Raspuns frecventa, wp, ws, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
        
            % axes_handle = subplot(3, 8, i);
            % current_title = get(get(axes_handle, 'Title'), 'String');
            % new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
            % title(axes_handle, new_title);

            figure(nr_fig+1);
            [h2, pr2] = PFO_2CD_FTJ(M, K, N, pi-ws, pi-wp);
            plotare_matrice_3_8(M-1, i, h2, w, pi-ws, pi-wp, metoda, filtru);
            sgtitle(['Raspuns frecventa, pi-ws, pi-wp, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);

            % axes_handle = subplot(3, 8, i);
            % current_title = get(get(axes_handle, 'Title'), 'String');
            % new_title = {current_title, ['Perf rel: ', num2str(pr2), '%']};
            % title(axes_handle, new_title);

            figure(nr_fig+2);
            plotare_matrice_8_2(M-1, i, h1, h2, metoda);
            sgtitle(['Comparatie secvente pondere, N=', num2str(N), ' ', 'K=', num2str(coef), '*M'], 'FontSize', 12);
        
            i = i + 1;
        end
        nr_fig = nr_fig + 3;
    end
end

%% FTS
w = linspace(0, pi, 5000);
filtru = 'FTS';
N_vect = [250 500 1000];
coef_vect = [1/4 1/2 3/4];
% N_vect = [1000];
% coef_vect = [1/2];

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
            [h1, pr1] = PFO_2CD_FTS(M, K, N, wp, ws);
            plotare_matrice_3_8(M-1, i, h1, w, wp, ws, metoda, filtru);
            sgtitle(['Raspuns frecventa, wp, ws, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
        
            % axes_handle = subplot(3, 8, i);
            % current_title = get(get(axes_handle, 'Title'), 'String');
            % new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
            % title(axes_handle, new_title);

            figure(nr_fig+1);
            [h2, pr2] = PFO_2CD_FTS(M, K, N, pi-ws, pi-wp);
            plotare_matrice_3_8(M-1, i, h2, w, pi-ws, pi-wp, metoda, filtru);
            sgtitle(['Raspuns frecventa, pi-ws, pi-wp, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);

            % axes_handle = subplot(3, 8, i);
            % current_title = get(get(axes_handle, 'Title'), 'String');
            % new_title = {current_title, ['Perf rel: ', num2str(pr2), '%']};
            % title(axes_handle, new_title);

            figure(nr_fig+2);
            plotare_matrice_8_2(M-1, i, h1, h2, metoda);
            sgtitle(['Comparatie secvente pondere, N=', num2str(N), ' ', 'K=', num2str(coef), '*M'], 'FontSize', 12);
        
            i = i + 1;
        end
        nr_fig = nr_fig + 3;
    end
end

%%
%% FTS
w = linspace(0, pi, 5000);
filtru = 'FTB';
N_vect = [250 500 1000];
coef_vect = [1/4 1/2 3/4];
% N_vect = [1000];
% coef_vect = [1/2];

nr_fig = 1;
for N = N_vect
    for coef = coef_vect

        figure(nr_fig);
        hold on;
        
        figure(nr_fig+2);
        hold on;
        
        i = 1;

        for M = M_vect

            K = M * coef;
            metoda = ['K=', num2str(K)];

            figure(nr_fig);
            [h1, pr1] = PFO_2CD_FTB(M, K, N, wp, ws);
            plotare_matrice_3_8(M-1, i, h1, w, wp, ws, metoda, filtru);
            subplot(3, 8, i);
            hold on;
            sgtitle(['Raspuns frecventa, wp, ws, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
            line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
            line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
            hold off;

            subplot(3, 8, i+8);
            hold on;
            sgtitle(['Raspuns frecventa, wp, ws, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
            line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
            line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
            hold off;

            subplot(3, 8, i+16);
            hold on;
            sgtitle(['Raspuns frecventa, wp, ws, N=', num2str(N), ' ', 'K=', num2str(coef), '*M']);
            line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
            line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
            hold off;
        
            % axes_handle = subplot(3, 8, i);
            % current_title = get(get(axes_handle, 'Title'), 'String');
            % new_title = {current_title, ['Perf rel: ', num2str(pr1), '%']};
            % title(axes_handle, new_title);

            figure(nr_fig+2);
            plotare_matrice_8_2(M-1, i, h1, h2, metoda);
            sgtitle(['Comparatie secvente pondere, N=', num2str(N), ' ', 'K=', num2str(coef), '*M'], 'FontSize', 12);
        
            i = i + 1;
        end
        nr_fig = nr_fig + 3;
    end
end
%%

M = 80;
K = M/2;
N = 500;

h = PFO_2CD_FTB(M, K, N, wp/pi, ws/pi);

figure;
stem(h);

[H, ~] = freqz(h, 1, w');

figure;
plot(w/pi, abs(H));
figure;
plot(w/pi, 20*log10(abs(H)));
%%

filtru = 'FTB';
metoda = '';
plotare_matrice_3_8(M-1, 1, h, w, wp, ws, metoda, filtru);

%%
M = 20;
K = M/2;
N = 500;

h = PFO_2CD_FTJ(M, K, N, wp/pi, ws/pi);

[H, ~] = freqz(h, 1, w');
H_dB = 20 * log10(abs(H));

figure;
subplot(1, 3, 1);
hold on;
plot(w/pi, abs(H));
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine'); 
title(['Amp, ',metoda,', M=', num2str(M+1)]);
% if i == 1
%     if strcmp(filtru, 'FTJ')
%         legend('Amp', 'w trecere', 'w stopare');
%     elseif strcmp(filtru, 'FTS')
%         legend('Amp', 'w stopare', 'w trecere');
%     elseif strcmp(filtru, 'FTB')
%         legend('Amp', 'w stopare 1', 'w trecere 1');
%     end
% end
hold off;

subplot(1, 3, 2);
hold on;
plot(w/pi, H_dB);
line([wp/pi wp/pi], ylim, 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], ylim, 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-ws)/pi (pi-ws)/pi], ylim, 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], ylim, 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Amplitudine dB'); 
title(['Amp dB, ',metoda,', M=', num2str(M+1)]);
% if i == 1
%     if strcmp(filtru, 'FTJ')
%         legend('Amp dB', 'w trecere', 'w stopare');
%     elseif strcmp(filtru, 'FTS')
%         legend('Amp dB', 'w stopare', 'w trecere');
%     elseif strcmp(filtru, 'FTB')
%         legend('Amp dB', 'w stopare 1', 'w trecere 1');
%     end
% end
hold off;

subplot(1, 3, 3);
hold on;
plot(w/pi, unwrap(angle(H)));
y_limits = ylim;  
y_min = y_limits(1);
y_max = y_limits(2);
line([wp/pi wp/pi], [y_min y_max], 'Color', 'r', 'LineWidth', 1, 'LineStyle', '-');
line([ws/pi ws/pi], [y_min y_max], 'Color', 'g', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-ws)/pi (pi-ws)/pi], [y_min y_max], 'Color', 'b', 'LineWidth', 1, 'LineStyle', '-');
line([(pi-wp)/pi (pi-wp)/pi], [y_min y_max], 'Color', 'y', 'LineWidth', 1, 'LineStyle', '-');
xlabel('Frecvența normalizată');
ylabel('Faza');
title(['Faza, ',metoda,' M=', num2str(M+1)]);
% if i == 1
%     if strcmp(filtru, 'FTJ')
%         legend('Faza', 'w trecere', 'w stopare');
%     elseif strcmp(filtru, 'FTS')
%         legend('Faza', 'w stopare', 'w trecere');
%     elseif strcmp(filtru, 'FTB')
%         legend('Faza', 'w stopare 1', 'w trecere 1');
%     end
% end
hold off;






