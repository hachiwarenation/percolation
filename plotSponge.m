%colours = [block empty filled]

function plotSponge(Sponge)

sz = size(Sponge);

grid on
hold on

axis([0 sz(2) 0 sz(1)])

%the rows and coluns are unusal
for col = 1:sz(2)
    for row = 1:sz(1)
        colour = Sponge(col,row);
        rectangle('Position',[row-1 sz(2)-col 1 1], 'FaceColor',colour)
    end
end
