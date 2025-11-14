% Exactly define the discrepancy function for irrational rotation
% Find corresponding probability density function exactly
% Compute support, variance, and kurtosis

% Hannah Kravitz, Portland State University
% December 2023 - updated November 2025

clear; close all;

N_terms=250; %number of terms in the sum;
rho=pi;
%adjust rho to be in [0,1)
if rho>=1; rho=rho-floor(rho); end

filled_in=1; %set to 0 to show pdf plot without filling it in

[closed_circs_x, open_circs_x, closed_circs, open_circs] = compute_branches(rho, N_terms);
[all_y, freq_vals] = compute_pdf(closed_circs, open_circs, N_terms);
stats = compute_stats(all_y, freq_vals);

fig1 = plot_branches(closed_circs_x, open_circs_x, closed_circs, open_circs, N_terms);
fig2 = plot_pdf(all_y, freq_vals, N_terms,filled_in);
