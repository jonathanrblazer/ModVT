function dumpdeltaintensity(chips)
% function dumpdeltaintensity(chips)
% chips is an 8-bit number indicating whether each camera is sent

global gVTups

gVTups = sprintf('dumpdeltaintensity %d;',chips);
