function [yn, yorigin] = fold(xn, xorigin)
    yorigin = length(xn) - xorigin + 1;
    for i = 1:length(xn)
        yn(i) = xn(length(xn) - i + 1);
    end
    yn = yn'
endfunction

xn = [1,3,5,7];
xorigin = 2;
[yn, yorigin] = fold(xn, xorigin);

clf();
m = -xorigin+1:length(xn)-xorigin;
subplot(1, 2, 1)
plot2d3(m, xn);
title("Original signal x(n)");
xlabel("n");
ylabel("x(n)");
subplot(1, 2, 2)
n = -m;
n = gsort(n, 'g', 'i');
plot2d3(n, yn);
title("Folded signal y(-n)");
xlabel("n");
ylabel("y(-n)");

