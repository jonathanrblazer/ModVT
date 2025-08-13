function centerset(smmnn)
% function centerset(smmnn)
% set center for one image sensor (for stereo)
% s = 1,2 which sensor; other values cause no action
% mm = row
% nn = column
%
global gVTups

gVTups = sprintf('centerset %d;',smmnn);
