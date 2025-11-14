function stats = compute_stats(all_y, freq_vals)
%compute variance
%the integral of cj*y^2 is cj/3*(y(j+1)^3-y(j)^3)
variance = 0;
for j = 1:size(all_y, 2)-1
    variance = variance + freq_vals(j)/3* (all_y(j+1)^3 - all_y(j)^3);
end

%compute kurtosis
%the integral of cj*y^4 is cj/5*(y(j+1)^5-y(j)^5)
kurto = 0;
for j = 1:size(all_y, 2)-1
    kurto = kurto + (freq_vals(j) / 5) *(all_y(j+1)^5 - all_y(j)^5);
end
kurto=kurto/variance^2;

%compute support
support=max(all_y)-min(all_y);

%for nice exporting
stats.variance = variance;
stats.kurtosis = kurto;
stats.support = support;
end