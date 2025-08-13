function dumpgrabbed(chips)
% function dumpgrabbed(chips)
% chips is an 8-bit number indicating whether each camera is sent

global gVTups

gVTups = sprintf('dumpgrabbed %d;',chips);
