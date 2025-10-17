function [h, pr] = PFO_2CD_FTS(M, K, N, wp, ws)
    
    R = zeros(M, M);
    r = zeros(M, 1);
    
    np = floor(wp * N / pi);
    ns = ceil(ws * N / pi);

    for i = 1:M
        for j = 1:M 
            R(i, j) = sum_cos(0, np, i, j, N) + sum_cos(ns, N-1, i, j, N);
        end
    
        r(i) = 1/2 * sum_cos(ns, N-1, K, i, N);
    end
    
    h = R\r;
    pr = 100*r'*h/(pi-ws);
    
    function sum = sum_cos(n_begin, n_end, a, b, N)
        
        sum = 0;
    
        for n = n_begin : n_end
            wn = n*pi/N;
            sum = sum + cos((a-b) * wn);
        end
    
    end

end