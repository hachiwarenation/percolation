tiledlayout(2,4)

n = 10;
trials = 1000;
p = [0.2 0.4 0.5 0.55 0.6 0.65 0.7 0.8];

for k = 1:8
    nexttile
    vispercdist(n,p(k),trials)
    title("p = "+num2str(p(k)))
end
