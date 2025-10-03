n=1000;
p=[1e-4,5e-4,0.001,0.005,0.01,0.02,0.05,0.08,0.1,0.2];
t=zeros(size(p));

for index=1:length(p)
    i=p(index);
    s=max(1, round(1/sqrt(i)));
    t(index)= n/s + n*(1-(1-i)^s);
end

figure;
plot(p,t);
xlabel('p'); 
ylabel('Expected Number of Tests'); 
