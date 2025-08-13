function ctrqry(arg)
% function ctrary(arg)
% controller object quick command (for Generation 1 drone)
% arg = cccaaa
% ccc is command
% aaa is argument
%
% this is just like ctrcmd except that it only queries the parameter
% associated with command ccc. If |arg|<1000 then it queries the parameter
% associated with command arg.
%
global gVTups

gVTups = sprintf('ctrqry %d;',arg);
