%visualise a percolation

function visperc(n, p)

[~,Sponge] = percolatesim(n,p);

grid on
hold on

axis([0 n 0 n])

%the rows and coluns are unusal
for col = 1:n
    for row = 1:n
        if Sponge(col,row) == 0
            colour = 'black';
        elseif Sponge(col,row) == 1
            colour = 'white';
        else
            colour = 'blue';
        end
        rectangle('Position',[row-1 n-col 1 1], 'FaceColor',colour)
    end
end
