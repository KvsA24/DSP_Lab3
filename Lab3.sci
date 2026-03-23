function [yn, yorigin] = convolution(xn, xorigin, hn, horigin)
    yn = conv(xn, hn);
    yorigin = xorigin + horigin - 1;
endfunction

xn = [1, 2, -4, 3];
xorigin = 2;
n1 = -xorigin+1:length(xn)-xorigin;
hn = [3, 2, 4, -1];
horigin = 3;
h1 = -horigin+1:length(hn)-horigin;
[yn, yorigin] = convolution(xn, xorigin, hn, horigin);
n = -yorigin+1:length(yn)-yorigin;

clf();

subplot(1,3,1);
plot2d3(n1,xn);
title("x(n)");
plot(0,xn(xorigin),'r*'); 
xlabel("n");
xgrid();

subplot(1,3,2);
plot2d3(n2,hn);
plot(0,hn(horigin),'r*'); 
title("h(n)");

xlabel("n");
xgrid();

subplot(1,3,3);
plot2d3(n,yn);
plot(0,yn(yorigin),'r*'); 
title("y(n)=x(n)*h(n)");
xlabel("n");
xgrid();

