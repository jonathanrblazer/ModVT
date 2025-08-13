% VTsetup
%
% Created April 23, 2020
% UPDATED July 4, 2025
% Sets up structures and variables for VT (video terminal)

goVT

% global VTSER tim VTserialname gVTups last_valid_time;
global VTSER tim VTserialname gVTups;

availablePorts = serialportlist("available");  % Get list of available ports

if isempty(availablePorts)
    error('No available serial ports found. Check device connection.');
elseif numel(availablePorts) == 1
    VTserialname = availablePorts{1};
    fprintf('Automatically selecting the only available port: %s\n', VTserialname);
else
    % Multiple ports found - prompt user
    fprintf('Available serial ports:\n');
    for i = 1:length(availablePorts)
        fprintf('%d: %s\n', i, availablePorts{i});
    end
    
    validSelection = false;
    while ~validSelection
        sel = input('Select port number: ');
        if sel >= 1 && sel <= length(availablePorts)
            VTserialname = availablePorts{sel};
            validSelection = true;
        else
            fprintf('Invalid selection. Please enter a number between 1 and %d\n', length(availablePorts));
        end
    end
end

% Now continue with your existing setup code
fprintf('Using serial port: %s\n', VTserialname);
% fprintf('Setting up serial object...\n');


% Packet buffer - used to store an individual packet while it gets filled
VTpbuflength = 1000000;
VTpbuf = zeros(1,VTpbuflength);
VTpbufend = 0;

% Text buffer - used to dump text to screen
VTtbuflength = 100000;
VTtbuf = zeros(1,VTtbuflength);
VTtbufend = 0;

% Serial object setup
VTBaudRate = 115200.0;%9600;%115200;%921600;
VTSER = serialport(VTserialname,VTBaudRate);
VTSER.InputBufferSize = 10000000;

% trace variable
fprintf('Establishing trace space...\n');

if exist('VTtrace', 'var')
    clear VTtrace;
end
VTtraceindex = 0;
for j = 1:100000
    VTtrace{j} = [];
end


% Special characters
fprintf('Setting up special characters...\n');
VTchar_ESC = 27; % escape character
VTchar_BIN = 1; % start generic binary packet (of bytes)
VTchar_TXT = 2; % start generic text packet
VTchar_MTE = 3; % start MATLAB text packet: string gets evaluated with eval()
VTchar_AUS = 4; % start packet of array of Unsigned Shorts
VTchar_TRR = 128; % reset trace index (no packet here)
VTchar_TRC = 129; % start generic trace packet
VTchar_END = 0; % end packet

% VTescaped: 1/0 on whether or not we are in an escape sequence
VTescaped = 0;
VTpackettype = 0; % will record the packet type

VTsetuptimer
start(tim)

%pause(1); % Wait 1 second
%gVTups = sprintf('framedelay %d;',100);pause(1); % Wait 1 second
%gVTups = sprintf('anchorrow %d;',10);pause(1); % Wait 1 second
%gVTups = sprintf('anchorcol %d;',10);pause(1); % Wait 1 second
%gVTups = sprintf('numrows %d;',100);pause(1); % Wait 1 second
%gVTups = sprintf('numcols %d;',100);pause(1); % Wait 1 second
%gVTups = sprintf('sensormode %d;',60);pause(2); % Wait 1 second
%gVTups = sprintf('sensormode %d;',1);pause(1); % Wait 1 second
%input('Waiting to grablog... (Present plain texture and press Enter to continue)', 's'); % Wait for user input
%gVTups = sprintf('grablog;'); pause(2); % Send grablog and wait 1 second
%gVTups = sprintf('usecal %d;', 1); pause(1); % Send usecal 1 and wait 1 second
%gVTups = sprintf('debugmode %d;',111);

fprintf('...Done!\n');
