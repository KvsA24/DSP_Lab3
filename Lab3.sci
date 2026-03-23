function [yn, yorigin] = multi(x1n, x1origin, x2n, x2origin)
    totalDif = x1origin - x2origin;
    if totalDif > 0 then
        x2n = [zeros(1,totalDif) x2n];
    elseif totalDif < 0 then
        x1n = [zeros(1,abs(totalDif)) x1n];
    end
    lengthDif = length(x1n) - length(x2n);
    if lengthDif > 0 then
        x2n = [x2n zeros(1,lengthDif)];
    elseif lengthDif < 0 then
        x1n = [x1n zeros(1,abs(lengthDif))];
    end
    
    yn = x1n.*x2n;
    yorigin = max(x1origin, x2origin);
    n = -yorigin+1:length(yn)-yorigin;
endfunction
x1n = [0, 1, 3, -2];
x1origin = 1;
x2n = [1, -3, 2, 3];
x2origin = 2;
n1 = -x1origin+1:length(x1n)-x1origin;
n2 = -x2origin+1:length(x2n)-x2origin;

[yn, yorigin] = multi(x1n, x1origin, x2n, x2origin);


clf();
subplot(1, 3, 1);
plot2d3(n1, x1n);
plot(0,x1n(x1origin),'r*'); 
title("Signal x1");

xlabel("n");
ylabel("x1");
subplot(1, 3, 2);
plot2d3(n2, x2n);
plot(0,x2n(x2origin),'r*'); 
title("Signal x2");

xlabel("n");
ylabel("x2");
subplot(1, 3, 3);
plot2d3(n, yn);
plot(0,yn(yorigin),'r*'); 
title("Signal y=x1+x2");
xlabel("n");
ylabel("y=x1+x2");

