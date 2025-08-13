function cyclemode(cmode)
% function cyclemode(cmode)
% 0 = None (reserved)
% 1 = wait
% 2 = run with acq
% 3 = acq one
% 4 = syn one

global gVTups

gVTups = sprintf('cyclemode %d;',cmode);
