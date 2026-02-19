% Determine folder where this script is located
thisFile = mfilename('fullpath');
baseDir  = fileparts(thisFile);

% Add project folders to MATLAB path
addpath(baseDir);
addpath(fullfile(baseDir, 'VTCode'));
addpath(fullfile(baseDir, 'InterfaceCode'));
addpath(fullfile(baseDir, 'UtilityFunctions'));

% Change working directory to project root
cd(baseDir);
