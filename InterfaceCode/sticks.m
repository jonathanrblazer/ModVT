function sticks(val)
% function sticks(val)
% directly sets the SBus of one channel.
% val is of form cnnnn
%
% c is channel, nnnn is value. 992 value is neutral unless otherwise
%   0 = throttle
%   1 = pitch
%   2 = roll
%   3 = yaw rate
%   4 = arm/disarm 1100 threshold
%   5 = throttle multiplier
%   6 = hover stick 1100 threshold
%   7 = OA stick 1100 threshold
%
% also, sending val = negative or 0 resets to 992. 
%
% sticks aer set valid unless val is negative

global gVTups

gVTups = sprintf('sticks %d;',val);
