function enablestereo(en)
% function enablestereo(en)
% 1/0 on whether to enable stereo algorithm computation during regular 
% program execution
global gVTups

gVTups = sprintf('enablestereo %d;',en);
