function [yn, yorigin] = advance(xn, xorigin, k)
    if k < 0 then
        return;
    end
    yorigin = xorigin + k
    yn = xn
endfunction
xn = [1, -2, 3, 6];
xorigin = 3;
k = 1;
[yn, yorigin] = advance(xn,xorigin,k)
m = -xorigin+1:length(xn)-xorigin;

clf();
subplot(1, 2, 1)
plot2d3(m, xn);
title("Original signal x(n)");
xlabel("n");
ylabel("x(n)");
subplot(1, 2, 2)
n = m-1;
plot2d3(n, yn);
title("Advanced signal y(n+1)");
xlabel("n");
ylabel("y(n+1)");
