function ptlr(layer,row)
% function ptlr(layer,row)
% for patch track designation- set layer and row
upval = layer * 1000 + row;

global gVTups

gVTups = sprintf('ptlr %d;',upval);
