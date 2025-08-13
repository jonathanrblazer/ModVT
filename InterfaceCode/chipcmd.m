function chipcmd(arg)
% function chipcmd(arg)
% sends a literal command to the chip
% valid only for Piedmont, Rockcreek, and Stonyman/Hawksbill
%
global gVTups

gVTups = sprintf('chipcmd %d;',arg);
