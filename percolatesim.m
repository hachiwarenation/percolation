%percolation sim
function [success, Sponge] = percolatesim(n, p)
%2. create an nxn grid of blocked cells or empty (Sponge) using a
%binomial distribution trials 1
trials = 1;
Sponge = binornd(trials, p, [n, n]);


%3. percolate simulation
success = 0; %3.0 set percolation success to 0
moveMade = 1; %has a move been made during this pass?

%3.1 fill top row cells
for topcell = 1:n
    if Sponge(1,topcell) == 1
        Sponge(1,topcell) = 2;
    end
end

%3.5 run only if a change happened in the previous pass
while moveMade == 1
    moveMade = 0;
    %3.4 repeat for rows and columns
    for x = 1:n
        for y = 1:n
            %3.2 check for each filled cell, if it is adjacent to any empty cells
            if Sponge(x,y) == 2
                neighbours = limitnum([x+1, y; x, y-1; x-1, y; x, y+1], [1,n]);
                for countNeighbour = 1:4
                    neighcoords = neighbours(countNeighbour,:);
                    %3.3 fill the cell if it is empty
                    if Sponge(neighcoords(1),neighcoords(2)) == 1
                        Sponge(neighcoords(1),neighcoords(2)) = 2;
                        moveMade = 1; %a move has happened in this pass
                    end
                end
            end
        end
    end
end

%3.6 if any cells on the bottom row are filled, sponge is percolated
for bottomcell = 1:n
    if Sponge(end,bottomcell) == 2
        success = 1;
    end
end
