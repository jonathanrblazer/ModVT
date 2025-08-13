function unlockeeprom(key)
% function unlockeeprom(key) - use key==123 to lock

global gVTups

gVTups = sprintf('unlockeeprom %d;',key);
