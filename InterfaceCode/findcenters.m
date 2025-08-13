function findcenters(chips)
% function findcenters(chips)
% finds the centers of cameras, with bright light being the center
% chips = # chips, currently only 2 supported
%
global gVTups

gVTups = sprintf('findcenters %d;',chips);
