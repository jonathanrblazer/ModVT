function findcenterone(s)
% function findcenterone(s)
% find center for one image sensor (for Gen 2 drone)
% s = 0...5 which sensor; other values cause no action
%
global gVTups

gVTups = sprintf('findcenterone %d;',s);
