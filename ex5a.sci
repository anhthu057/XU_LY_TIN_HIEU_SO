N = 20;
n = 0:N-1;
x = sin(2*%pi*2*n/N);

clf();
plot2d3(n, x, style=2);
plot(n, x, 'o', 'markerfacecolor', 'b', 'markersize', 6);
xgrid();
xlabel('n');
ylabel('x(n)');
title('Do thi tin hieu x(n) = sin(2*pi*2*n/20)');
