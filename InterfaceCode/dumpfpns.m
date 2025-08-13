function dumpfpns(chips)
% function dumpfpns(chips)
% chips is an 8-bit number indicating whether each camera is sent

global gVTups

gVTups = sprintf('dumpfpns %d;',chips);
