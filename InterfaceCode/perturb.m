function perturb(pval)
% function perturb(pval)
% perturb WFI or DWFI
% pval is of form (-)abb
% a is the axis 1=X, 2=Y, 3=Z, 4=DX, 5=DY, 6=DZ
% bb is the perturb value in hundreds
% (-) is an optional sign
% example: 150 adds 0.5 to X WFI
% example: -520 adds -0.2 to Y DWFI

global gVTups

gVTups = sprintf('perturb %d;',pval);
