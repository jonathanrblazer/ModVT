function setcenterone(smmnn)
% function setcenterone(smmnn)
% set center for one image sensor (for Gen 2 drone)
% s = 0...5 which sensor; other values cause no action
% mm = row
% nn = column
%
global gVTups

gVTups = sprintf('setcenterone %d;',smmnn);
