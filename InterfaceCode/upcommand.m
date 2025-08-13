function upcommand(cmd,arg1,arg2)
% function upcommand(cmd,arg1,arg2)
% each of these values may be in 0...99

global gVTups
val = cmd*10000 + arg1*100 + arg2;
gVTups = sprintf('upcommand %d;',val);