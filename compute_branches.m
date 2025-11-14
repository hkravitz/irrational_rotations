function [closed_circs_x, open_circs_x, closed_circs, open_circs] = compute_branches(rho, N_terms)

%create list of discontinuities
k=1:N_terms;
disc_list=ceil(k*rho)-k*rho;
disc_list=disc_list(disc_list>0);
disc_list_sort=[0,sort(disc_list)]; %sort from smallest to largest (add 0)

%find y-intercept
i=1:N_terms;
y_int=rho*N_terms*(N_terms+1)/2 - N_terms/2 -(sum(floor((i*rho))));

%Delta x between consecutive terms. 
%last Delta x in the list is between the last discontinuity and 1
dx_list=diff([disc_list_sort,1]); 

%find the start/endpoints for each branch
%start: closed circle, end: open
closed_circs=zeros(size(disc_list_sort));
open_circs=zeros(size(disc_list_sort));

%first "closed circle" is the y-intercept
closed_circs(1,1)=y_int;
for j=1:size(disc_list_sort,2)-1
    %b_i = a_i + N * Delta x
    open_circs(1,j)=closed_circs(1,j)+N_terms*dx_list(1,j);

    %jump down 1
    closed_circs(1,j+1)=open_circs(1,j)-1;
end

%ends on an open circle
open_circs(1,end)=closed_circs(1,end)+N_terms*dx_list(1,end);

%x-values where the open/closed circles occur
closed_circs_x=disc_list_sort;
open_circs_x=[disc_list_sort(2:end),1]; %shifted over by 1 index
end