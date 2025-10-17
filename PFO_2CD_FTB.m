function [h, pr] = PFO_2CD_FTB(M, K, N, wp, ws)
    
    R = zeros(M, M);
    r = zeros(M, 1);
    
    w_sort = [wp ws pi-wp pi-ws];
    w_sort = sort(w_sort);
    [w1, w2, w3, w4] = deal(w_sort(1), w_sort(2), w_sort(3), w_sort(4));

    n1 = floor(w1 * N / pi);
    n2 = ceil(w2 * N / pi);
    n3 = floor(w3 * N / pi);
    n4 = ceil(w4 * N / pi);

    for i = 1:M
        for j = 1:M 
            R(i, j) = sum_cos(0, n1, i, j, N) + sum_cos(n2, n3, i, j, N) + sum_cos(n4, N-1, i, j, N);
        end
    
        r(i) = 1/2 * sum_cos(n2, n3, K, i, N);
    end
    
    h = R\r;
    pr = (100*r'*h/w3-w2)/pi;

    function sum = sum_cos(n_begin, n_end, a, b, N)
        
        sum = 0;
    
        for n = n_begin : n_end
            wn = n*pi/N;
            sum = sum + cos((a-b) * wn);
        end
    
    end

end