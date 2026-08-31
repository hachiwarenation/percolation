## Percolation
The idea is that there is a grid of cells (a sponge) with some probability _p_ of either being filled or empty. We ask, how likely is a liquid able to propagate to the end of the cell?

#### Rules
- The liquid can only propagate from empty cells to other empty cells
- The liquid can propagate to the neighbouring empty cells horizontally or vertically, not diagonally
- The liquid starts at the top of the sponge
- Full percolation occurs if any liquid reaches the bottom row of the sponge

#### Results
Around a probability of _p_ = 0.6, the percolation probability _P_ shoots right up to 1. For _p_ ~< 0.6, P is zero. This is demonstrated empirically in "percolation.m". The script "manypercolateplots.m" illustrates how likely a cell is to contain liquid at a probability _p_, with the intensity of the blue colour corresponding to a higher probability of being hydrated. This also transitions from mostly dry to very wet around _p_ = 0.6, shown by the differences in colour distribution for the plots _p_ = 0.55, _p_ = 0.6 and _p_ = 0.65.
