function [h, pr] = firls_FTB_c(M,w_p,w_s,K)

%
% BEGIN
%
% Constants & Messages 
% ~~~~~~~~~~~~~~~~~~~~
	FN = '<FIRLS_FTB_C>: ' ;
	E1 = [FN 'Missing, empty or inconsistent input data => empty output. Exit.'] ; 
%
% Faults preventing
% ~~~~~~~~~~~~~~~~~
	h = [] ; 
	if (nargin < 3)
	   war_err(E1) ;
	   return ; ; 
	end ; 
	M = round(abs(M(1))) ; 
	if ~M
	   war_err(E1) ;
	   return ; ; 
	end ; 
	w_p = abs(w_p(1)) ; 
	if (w_p < eps) || (w_p >= (1-eps))
	   war_err(E1) ;
	   return ; ; 
	end ; 
	w_s = abs(w_s(1)) ; 
	if (w_s < eps) || (w_s >= (1-eps))
	   war_err(E1) ;
	   return ; ; 
	end ; 
	if (w_p > w_s)
	   FN = w_p ; 
	   w_p = w_s ; 
	   w_s = FN ; 
	end ; 
	if (nargin < 4)
	   K = M/2 ;
	end ; 
	K = abs(K(1)) ; 
%
% Filter design
% ~~~~~~~~~~~~~
	w_sort = [w_p w_s 1-w_p 1-w_s];
    w_sort = sort(w_sort);
    [w1, w2, w3, w4] = deal(w_sort(1), w_sort(2), w_sort(3), w_sort(4));
    
    M = (0:M)';			% This is the filter support.
	R = w1*sinc(M*w1) + w3*sinc(M*w3) - w2*sinc(M*w2) - w4*sinc(M*w4) + eye(size(M));
	R = toeplitz(R);		% This is the matrix to invert.
	r = w3*sinc((K-M)*w3) - w2*sinc((K-M)*w2);	% This is the free vector.
	h = R\r;
    pr = 100*r'*h/(w3-w2);
%
% END
%
