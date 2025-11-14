function [fig] = plot_branches(closed_circs_x, open_circs_x, closed_circs, open_circs, N_terms)

fig=figure(1);
hold on;

for j=1:size(closed_circs,2)
    plot([closed_circs_x(1,j), open_circs_x(1,j)],...
        [closed_circs(1,j), open_circs(1,j)], ...
        'b-', 'LineWidth', 2)
end

hold off
ylabel(sprintf('$D_{%g}(x,\\rho)$',N_terms), 'Interpreter', 'Latex')
xlabel(sprintf('$x$'), 'Interpreter', 'Latex')
set(gca,'fontsize',16)
grid on; box on;
end