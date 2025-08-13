function copyshift(en)
% function copyshift(en)
% set copyshift. tens shifts rows, units shifts columns. 5 neutral
% This is for testing stereo algorithms. Essentially the contents of
% imager 1 are overwritten to imager 2 shifted as appropriate.
% en=55 straight copy
% en=56 shift right one column
% en=65 shift down one row
% en=0 (default) disabled
global gVTups

gVTups = sprintf('copyshift %d;',en);
