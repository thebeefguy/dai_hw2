n=1000;
p=[1e-4,5e-4,0.001,0.005,0.01,0.02,0.05,0.08,0.1,0.2];
test=zeros(size(p));

for i=1:length(p)
    k=p(i);
    if n*k<1
        total=1+n*k+n*(1-k)*(1-(1-k)^(n-1));
    else
        t1=1;  
        t2=n*k*(1-exp(-1/(n*k)));
        t3=1-exp(-(n-1)/n);   
        t4=n*(1-k)*(1-exp(-1/(n*k)*t3));
        total=t1+t2+t4;
    end
    test(i)=total;
end
figure;
plot(p,test);
xlabel('p');
ylabel('ExpectedNumberofTests');
grid on;