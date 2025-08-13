function VTserialSetup()
    % Initialize VT environment
    try
        goVT(); % Add necessary folders to Matlab path
    catch ME
        error('Failed to run goVT: %s', ME.message);
    end

    % Find available serial ports and select the correct one
    VTserialname = detectVTControllerPort();
    if isempty(VTserialname)
        error('Could not find VT controller serial port');
    end
    fprintf('Using serial port: %s\n', VTserialname);

    % Global variables (consider using a struct or class to organize these)
    global VTSER VTpbuf VTpbufend VTtbuf VTtbufend VTtrace VTtraceindex VTescaped VTpackettype

    % Packet buffer - used to store an individual packet while it gets filled
    VTpbuflength = 1000000;
    VTpbuf = zeros(1, VTpbuflength, 'uint8');
    VTpbufend = 0;

    % Text buffer - used to dump text to screen
    VTtbuflength = 100000;
    VTtbuf = zeros(1, VTtbuflength, 'uint8');
    VTtbufend = 0;

    % Serial object setup with error handling
    VTBaudRate = 115200; % Standard baud rate for VT controller
    try
        % Configure serial port with timeout and proper termination
        VTSER = serialport(VTserialname, VTBaudRate);
        configureTerminator(VTSER, "LF"); % Use line feed as terminator
        VTSER.InputBufferSize = 10000000; % Large buffer for data reception
        VTSER.Timeout = 10; % 10-second timeout for operations
        configureCallback(VTSER, "terminator", @serialDataCallback);
        
        % Flush any existing data
        flush(VTSER);
    catch ME
        error('Failed to initialize serial port: %s', ME.message);
    end

    % Trace variable initialization
    fprintf('Establishing trace space...\n');
    if exist('VTtrace', 'var')
        clear VTtrace;
    end
    VTtraceindex = 0;
    VTtrace = cell(1, 100000); % Pre-allocate trace cell array

    % Special characters
    fprintf('Setting up special characters...\n');
    VTchar_ESC = 27; % escape character
    VTchar_BIN = 1;  % start generic binary packet (of bytes)
    VTchar_TXT = 2;  % start generic text packet
    VTchar_MTE = 3;  % start MATLAB text packet: string gets evaluated with eval()
    VTchar_AUS = 4;  % start packet of array of Unsigned Shorts
    VTchar_TRR = 128; % reset trace index (no packet here)
    VTchar_TRC = 129; % start generic trace packet
    VTchar_END = 0;  % end packet

    % State variables
    VTescaped = false; % Whether we are in an escape sequence
    VTpackettype = 0;  % Will record the packet type

    % Setup timer with error handling
    try
        VTsetuptimer();
        start(timer);
        fprintf('Serial communication setup completed successfully!\n');
        
        % Ensure resources are cleaned up on error or closure
        cleanupObj = onCleanup(@cleanupResources);
    catch ME
        cleanupResources();
        error('Failed to setup timer: %s', ME.message);
    end
end

function serialDataCallback(src, ~)
    % Callback function for handling incoming serial data
    global VTpbuf VTpbufend VTescaped VTpackettype
    
    try
        data = read(src, src.NumBytesAvailable, 'uint8');
        
        for i = 1:length(data)
            byte = data(i);
            
            % Handle escaped characters
            if VTescaped
                VTpbuf(VTpbufend + 1) = byte;
                VTpbufend = VTpbufend + 1;
                VTescaped = false;
                continue;
            end
            
            if byte == VTchar_ESC
                VTescaped = true;
                continue;
            end
            
            % Handle packet type bytes
            if VTpackettype == 0 && ismember(byte, [VTchar_BIN, VTchar_TXT, VTchar_MTE, VTchar_AUS, VTchar_TRR, VTchar_TRC])
                VTpackettype = byte;
                VTpbufend = 0; % Reset buffer for new packet
                continue;
            end
            
            % Handle packet end
            if byte == VTchar_END
                processCompletePacket();
                VTpackettype = 0;
                continue;
            end
            
            % Regular data byte
            if VTpackettype ~= 0
                if VTpbufend < length(VTpbuf)
                    VTpbuf(VTpbufend + 1) = byte;
                    VTpbufend = VTpbufend + 1;
                else
                    warning('Packet buffer overflow!');
                    VTpackettype = 0; % Abort current packet
                end
            end
        end
    catch ME
        warning('VTComm:CallbackError', 'Error in serial callback: %s', ME.message);
    end
end

function processCompletePacket()
    global VTpackettype VTpbuf VTpbufend VTtrace VTtraceindex
    
    % Extract the packet data
    packetData = VTpbuf(1:VTpbufend);
    
    switch VTpackettype
        case VTchar_BIN
            % Process binary packet
            disp('Received binary packet');
            
        case VTchar_TXT
            % Process text packet
            textData = char(packetData);
            fprintf('Received text: %s\n', textData);
            
        case VTchar_MTE
            % Process MATLAB command
            try
                command = char(packetData);
                fprintf('Executing: %s\n', command);
                eval(command);
            catch ME
                warning('VTComm:EvalError', 'Failed to execute command: %s', ME.message);
            end
            
        case VTchar_AUS
            % Process unsigned short array
            if mod(length(packetData), 2) ~= 0
                warning('Invalid AUS packet length');
                return;
            end
            ushortData = typecast(packetData, 'uint16');
            disp('Received unsigned short array:');
            disp(ushortData);
            
        case VTchar_TRC
            % Process trace packet
            VTtraceindex = VTtraceindex + 1;
            VTtrace{VTtraceindex} = packetData;
            
        otherwise
            warning('Unknown packet type: %d', VTpackettype);
    end
end

function portName = detectVTControllerPort()
    % Detect the correct COM port for the VT controller
    ports = serialportlist("available");
    
    if isempty(ports)
        error('No serial ports available');
    end
    
    % Try to identify the correct port (you may need to customize this)
    for i = 1:length(ports)
        portName = ports(i);
        fprintf('Checking port %s...\n', portName);
        
        try
            % Try to open the port and check for VT controller signature
            sp = serialport(portName, 115200, 'Timeout', 2);
            configureTerminator(sp, "LF");
            
            % Send identification command or check for specific response
            writeline(sp, "*IDN?");
            pause(0.1);
            
             if sp.NumBytesAvailable > 0
                response = readline(sp);
                if contains(response, "VT Controller")
                    delete(sp);
                    return;
                end
            end
            
            delete(sp);
        catch
            % Port might be in use or not responding
            continue;
        end
    end
    
    % If we get here, no port was identified
    portName = "";
end

function cleanupResources()
    % Cleanup function to ensure resources are properly released
    global VTSER
    
    fprintf('Cleaning up resources...\n');
    
    % Clean up serial port
    if exist('VTSER', 'var') && isvalid(VTSER)
        delete(VTSER);
        clear VTSER;
    end
    
    % Clean up timer
    timers = timerfindall;
    if ~isempty(timers)
        stop(timers);
        delete(timers);
    end
end