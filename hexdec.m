

function hex = hexdec(dec,mindigits)

hexadecimals = [string(0:9) "A" "B" "C" "D" "E" "F"];

n = 0;
maxval = 1;

%choose the lowest power of 16, n, that is geq the decimal.
while maxval <= dec
    n = n + 1;
    maxval = 16*maxval;
end

hex = "";

while n > 0
    n = n - 1;
    val = 16^n;
    digit = floor(dec/val);
    dec = dec - digit * val;
    hex = string(hex) + string(hexadecimals(1,digit+1));
end

while length(char(hex)) < mindigits
    hex = "0" + hex;
end


%902 = 2*11*41
%1 4 7 8 10 25