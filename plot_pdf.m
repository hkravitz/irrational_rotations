function [fig2] = plot_pdf(all_y, freq_vals, N_terms, filled_in)
x = reshape([all_y(1,1:end-1); all_y(1,2:end)], 1, []);
y = reshape([freq_vals; freq_vals], 1, []);

fig2=figure(2); clf;
if filled_in==1
area(x, y, 'FaceColor', [0.2314    0.6667    0.1961], ...
    'EdgeColor', [0.2314    0.6667    0.1961], ...
    'FaceAlpha',0.3);
else
area(x, y, 'FaceColor', 'None', ...
    'EdgeColor', [0.2314    0.6667    0.1961], ...
    'FaceAlpha',0.3);
end
hold off;
ylim([0 1.05*max(freq_vals)]);
xlim([1.05*min(all_y) 1.05*max(all_y)]);
ylabel('pdf$(y)$', 'Interpreter', 'Latex');
xlabel(sprintf('$y=D_{%g}(x,\\rho)$',N_terms), 'Interpreter', 'Latex');
set(gca,'fontsize',16)
grid off; box on;
end