% Exactly define the discrepancy function for irrational rotation
% Find corresponding probability density function exactly
% Compute support, variance, and kurtosis
% Compute over large N

% Hannah Kravitz, Portland State University
% December 2023 - updated November 2025

clear; close all;
rho=pi;
if rho>=1; rho=rho-floor(rho); end


N_list=2:1:1E3; %can sample in various ways if desired

supp_list = zeros(size(N_list));
kurto_list = zeros(size(N_list));
var_list = zeros(size(N_list));

%run the loop over many N
for count = 1:numel(N_list)
    N_terms = N_list(count);
    
    [~, ~, closed_circs, open_circs] = compute_branches(rho, N_terms);
    [all_y, freq_vals] = compute_pdf(closed_circs, open_circs, N_terms);
    stats = compute_stats(all_y, freq_vals);
    
    var_list(count) = stats.variance;
    kurto_list(count) = stats.kurtosis;
    supp_list(count) = stats.support;
    
end

figure(1);
t=tiledlayout(3,1); t.TileSpacing='compact'; t.Padding='compact';

%can change plots to loglog depending on particular needs
nexttile;
plot(N_list, supp_list,'b-', 'LineWidth', 0.25)
grid on; box on;
ax = gca; set(ax, 'fontsize',16)
ylabel('Supp(pdf)', 'Interpreter', 'Latex');
xlim([2 N_list(end)])
ax = gca; set(ax, 'XTickLabel', [], 'fontsize',16)

nexttile;
plot(N_list, var_list,'b-', 'LineWidth', 0.25)
ylabel('$\sigma^2_n$', 'Interpreter', 'Latex')
grid on; box on;
hold on;
ax = gca; set(ax, 'XTickLabel', [], 'fontsize',16)
xlim([2 N_list(end)])

nexttile;
plot(N_list, kurto_list,'b-', 'LineWidth', 0.25)
ylabel('$\kappa_n$', 'Interpreter', 'Latex')
xlabel('$N$', 'Interpreter', 'Latex')
grid on; box on;
ax = gca; set(ax, 'fontsize',16)
xlim([2 N_list(end)])