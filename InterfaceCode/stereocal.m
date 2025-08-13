function stereocal(method)
% function stereocal(method)
% method = 1 to reset calibration images
% method = 2 to add current images to calibration images
% method = 3 to subtract current images to calibration images
% method = 4 for pulsed LED and DI sequence to add to calib images
% method = 5 to dump out current calibration image set
% method = 6 to compute pixel-wise calibration
% method = 7 to compute block calibration
% method = 100 to dump calibration information
global gVTups

gVTups = sprintf('stereocal %d;',method);
