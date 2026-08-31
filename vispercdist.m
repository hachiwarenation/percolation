%visualise the percolation cells

function vispercdist(n,p,trials)

Oversponge = zeros(n,n);

Qsponge = string(Oversponge);

for k = 1:trials 
    [~,Sponge] = percolatesim(n,p);
    for x = 1:n
        for y = 1:n
            if Sponge(x,y) == 1
                Sponge(x,y) = 0;
            end
        end
    end
    Oversponge = 0.5*Sponge + Oversponge;
end

Oversponge = round(Oversponge / trials * 256);

for x = 1:n
    for y = 1:n
        % Colour the cell with a blueness
        Qsponge(x,y) = "#0000" + string(hexdec(Oversponge(x,y),2));
    end
end

plotSponge(Qsponge)



