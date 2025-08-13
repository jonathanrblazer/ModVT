function stereoblockradbank(bmmnn)
% function stereoblockradbank(bmmnn)
% sets radii of all blocks of a bank
% b is the bank to set. use 0 for all
% mm is the m radius. use 0 to not change
% nn is the n radius. use 0 to not change
%
% example 104 sets STUcalradius to 4
global gVTups

gVTups = sprintf('stereoblockradbank %d;',bmmnn);
