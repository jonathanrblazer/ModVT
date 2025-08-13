function movemask(msk)
% function movemask(msk)
% mask for generation of synthetic moving imagery for debugging

global gVTups

gVTups = sprintf('movemask %d;',msk);
