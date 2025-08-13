function ptcv(col,val)
% function ptcv(col,val)
% for patch track designation- set column and value, where value is in
% -499 ... 499
upval = col * 1000 + val + 500;

global gVTups

gVTups = sprintf('ptcv %d;',upval);
