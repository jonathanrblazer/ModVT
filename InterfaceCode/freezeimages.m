function freezeimages(mask)
% function freezeimages(mask)
% when nonzero, the bits of mask determine which images are UNFROZEN
global gVTups

gVTups = sprintf('freezeimages %d;',mask);
