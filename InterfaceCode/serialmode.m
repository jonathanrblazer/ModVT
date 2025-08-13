function serialmode(smode)
% function serialmode(smode)
% smode = 0: Raw text mode
% smode = 1: VT MATLAB mode

global gVTups

gVTups = sprintf('serialmode %d;',smode);
