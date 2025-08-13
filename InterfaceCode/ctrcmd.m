function ctrcmd(arg)
% function ctrcmd(arg)
% controller object quick command (for Generation 1 drone)
% arg = cccaaa
% ccc is command
% aaa is argument
% note that if argument is negative e.g. -cccaaa then a negative argument
% is sent. Also note that if |arg|<1000 the effect is that of a query
%
global gVTups

gVTups = sprintf('ctrcmd %d;',arg);
