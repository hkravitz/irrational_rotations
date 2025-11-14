function time1 = time_naive(rho, N_terms)

tic;
    
m=N_terms; %number of samples

    xlist = linspace(0, 1, m);
    S_list = zeros(size(xlist));
    for k = 1:size(xlist, 2)
        S = 0;
        for i = 1:N_terms
            S = S + mod(xlist(k) + i * rho, 1) - 1 / 2;
        end
        S_list(k) = S;
    end   

  time1= toc;
end