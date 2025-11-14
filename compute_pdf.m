function [all_y, freq_vals] = compute_pdf(closed_circs, open_circs, N_terms)
%% Compute the frequency distribution

%bin the y-axis
tol=100*N_terms*eps;
[all_y, ~, idx] = uniquetol([closed_circs, open_circs], tol); 

%map to the indices in all_y
start_indices = idx(1:numel(closed_circs));
end_indices = idx(numel(closed_circs)+1:end);

%find the indices corresponding to start/end points
all_indices = [start_indices; end_indices];

%put a +1 where a branch begins and -1 where it ends
all_values = [ones(numel(closed_circs), 1); -ones(numel(closed_circs), 1)];

%sum the +1/-1 (start/end) that happen at the same y-value (net change)
deltas = accumarray(all_indices, all_values, [numel(all_y) 1]);

counts = cumsum(deltas); %count the branches that fall within each interval
int_counts = counts(1:end-1)'; %last one is a zero
freq_vals=int_counts/N_terms; %convert to frequency by dividing by # terms
end