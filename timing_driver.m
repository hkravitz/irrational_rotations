
clear; close all;

time_all=0; %set to zero to time DTA only


%N_terms_values = 1000:1000:10000; 
%this range is ok for comparing the algorithms 
% but for DTA, we need higher and finer N

N_terms_values=10000:10000:1E7;
num_tests = length(N_terms_values);
times = zeros(num_tests, 3); %matrix to store times for each algorithm


rho=(1+sqrt(5))/2;

if rho >= 1; rho = rho - floor(rho); end

for test = 1:num_tests
    
    N_terms = N_terms_values(test);
    
    if time_all==1
    times(test, 1) = time_naive(rho,N_terms); %naive algorithm
    times(test,2) = time_vector(rho, N_terms); %vectorized naive algorithm
    end
    tic;
    compute_branches(rho,N_terms);
    times(test,3) = toc;
    
end

%plot the results
if time_all==1
figure(1);
hold on;
loglog((N_terms_values), (times(:, 1)), 'o-', 'Color', ...
    [0, 0, 1], 'MarkerFaceColor', [0, 0, 1])
loglog((N_terms_values), (times(:, 2)), 'o-', 'Color', ...
    [1, 0, 0], 'MarkerFaceColor', [1, 0, 0])
loglog((N_terms_values), (times(:, 3)), 'o-', 'Color', ...
    [0.39,0.83,0.07], 'MarkerFaceColor', [0.39,0.83,0.07])
end

if time_all==1
[p1,~]=polyfit(log(N_terms_values)', log(times(:,1)),1);
[p2,~]=polyfit(log(N_terms_values)', log(times(:,2)),1);
end

[p3,S]=polyfit(log(N_terms_values(1:end)), log(times(1:end,3)),1);
%S gives you the R^2 value

if time_all==1
log_fit_values1 = polyval(p1, log(N_terms_values));
log_fit_values2 = polyval(p2, log(N_terms_values));
end
log_fit_values3 = polyval(p3, log(N_terms_values));

if time_all==1
plot(N_terms_values, exp(log_fit_values3), 'k--', 'LineWidth', 2); 
plot(N_terms_values, exp(log_fit_values1), 'k--', 'LineWidth', 2); 
plot(N_terms_values, exp(log_fit_values2), 'k--', 'LineWidth', 2);
hold off;

xlabel('$N$', 'Interpreter', 'Latex');
ylabel('Time (sec)', 'Interpreter', 'Latex');
set(gca,'fontsize',16)
legend_naive = sprintf('Naive algorithm (Slope=%.2f)', p1(1));
legend_vect = sprintf('Naive algorithm (vectorized) (Slope=%.2f)', p2(1));
legend(legend_naive, legend_vect, 'Improved algorithm', 'Location', 'northwest', 'fontsize', 12);

end
legend_imp = sprintf('Improved algorithm (Slope=%.2f)', p3(1));
grid on; %grid minor;
xlim([N_terms_values(1) N_terms])
set(gca, 'FontSize', 16)


if time_all==0
figure(2);
hold on;
loglog(N_terms_values, times(:, 3), ':', 'LineWidth', 2, 'Color', [0.39,0.83,0.07]);
plot(N_terms_values, exp(log_fit_values3), 'k--', 'LineWidth', 2);
xlim([100 N_terms_values(end)])
xlabel('$N$', 'Interpreter', 'Latex');
ylabel('Time (sec)', 'Interpreter', 'latex');
grid on;
legend(legend_imp, 'Location', 'northwest', 'fontsize', 16);
set(gca, 'FontSize', 16)
end