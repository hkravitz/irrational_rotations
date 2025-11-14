
%sampling N
list1 = 1000:1000:1000000;
list2 = 2.^(1:19); %capture powers of 2 where the error is exactly zero
list3 = 10:10:10000;
qlist = unique([list1, list2, list3]);


r=1; %can change to r=2, 3, etc.

y_error=zeros(1,length(qlist));


for count=1:length(qlist)

q=qlist(count);
N_terms=r*q;
rho=1/q;
if rho>=1; rho=rho-floor(rho); end

[~, ~, closed_circs, open_circs] = compute_branches(rho, N_terms);
y_error(count)=max(abs(min(closed_circs)+r/2), abs(max(open_circs)-r/2));

end

%linear regression
x = r * qlist;
y = y_error;   
[p,~] = polyfit(x, y, 1); 
y_fit = p(1)*x;


figure(1); clf;
loglog(r*qlist, y_error, 'o', 'MarkerFaceColor', [0.39,0.83,0.07], 'MarkerEdgeColor',[0.39,0.83,0.07])
hold on;
loglog(r*qlist, y_fit, 'k--', 'LineWidth', 1.5)
loglog(r*qlist(y_error==0), ...
    1E-16, 'ro', 'MarkerFaceColor', [1, 0, 0], 'MarkerEdgeColor',[1, 0, 0])

legend_imp = sprintf('Linear fitting (Slope=%.2E)', p(1));
legend('Error>0', ...
    legend_imp, 'Error=0',...
    'Location', 'northwest', 'fontsize', 14, 'Interpreter', 'tex')

grid on;

xlim([10 qlist(end)]);

xlabel('$N$', 'Interpreter','Latex');
ylabel('||Error||_{\infty}', 'Interpreter','tex');
set(gca, 'FontSize', 16)




