% percolation challenge
% the the the the the the the 
% 

%1. define p the cell empty probability, n the sponge size
    %2. create an nxn grid of blocked cells or empty (Sponge)
    %3. percolate simulation
        %3.1 fill top row cells
            %3.2 check for each filled cell, if it is adjacent to any empty cells
            %3.3 fill the cell if it is empty
            %3.4 repeat for other rows
        %3.5 repeat again until no more empty cells adjacent to filled
        %3.6 if any cells on the bottom row are filled, sponge is percolated
%4. run the simulation several times for different p
%5. calculate c the percolation probability for each p
%6. plot c against p

%1. define p the cell empty probability, n the sponge size
n = 100;
points = 50;
pattempts = 10;

pArray = linspace(0,1,points);
cArray = 1:points;

tic
%4. run several times for different p
for k = 1:points

    successes = zeros(1,pattempts);

    % for each p, run multiple times
    p = pArray(k);
    for j = 1:pattempts
        [successes(1,j), Sponge] = percolatesim(n, p);
    end

    %5. calculate c the percolation probability for each p
    percolations = sum(successes);
    cArray(k) = percolations / pattempts;
end
toc

%6. plot c against p
plot(pArray,cArray)

