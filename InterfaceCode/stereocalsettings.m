function stereocalsettings(saa)
% function stereocalsettings(saa)
% sets one setting base on s to value aa
% s=1 STUcalradius
% s=2 STUsearch1
% s=3 STUsearch2
% s=4 STUblockradius
%
% example 104 sets STUcalradius to 4
global gVTups

gVTups = sprintf('stereocalsettings %d;',saa);
