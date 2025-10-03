s = 1:1000;
p = zeros(size(s));

for i = 1:length(s)
    k = s(i);
    p(i) = 1 - (1/k)^(1/k); % exact formula
end

[p_max, pool] = max(p);
s_best = s(pool);
disp(['Maximum p ~ ', num2str(p_max), ' for pool size s = ', num2str(s_best)]);
