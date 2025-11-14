function time2 = time_vector(rho, N_terms)

    tic;
    
    m=N_terms; %number of samples

    xlist = linspace(0, 1, m);
 
    i_vec = 1:N_terms; 
    S_list = sum(mod(xlist.' + i_vec * rho, 1) - 1/2, 2); %vectorized sum operation
  
    time2= toc;
end