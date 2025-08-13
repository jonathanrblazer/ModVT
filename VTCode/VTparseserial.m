% VTparseserial - parses either incoming data from serial or a testbench
global last_valid_time;
% Pull in data from either test set or serial
VTgotnewdata = 0; % flag for whether or not we got new data
if exist('VTtestinput')
    VTserialinput = VTtestinput;
    VTtestinput = [];
    if length(VTserialinput) >= 1
        VTgotnewdata = 1;
    end
    clear VTtestinput;
else
    if VTSER.NumBytesAvailable > 0
        VTserialinput = read(VTSER,VTSER.NumBytesAvailable, 'uint8');
        VTgotnewdata = 1;
        % last_valid_time = tic; % Reset timeout
    end
end

% parse data
if VTgotnewdata
    for VTi = 1 : length(VTserialinput)
        VTinchar = VTserialinput(VTi);
        
        if VTescaped == 0 % if we are not in an escaped state
            if VTinchar == VTchar_ESC
                % if we get ESC then we enter escaped state
                VTescaped = 1;
            else
                % add this byte to the input packet buffer
                VTpbufend = VTpbufend + 1;
                VTpbuf(VTpbufend) = VTinchar;
            end
        else % VTescaped == 1 we are in an escaped state
            VTescaped = 0; % escape sequence is currently just one byte
            switch VTinchar
                case VTchar_ESC
                    % we got the ESC while escaped- just add this packet to
                    % the input packet buffer
                    VTpbufend = VTpbufend + 1;
                    VTpbuf(VTpbufend) = VTinchar;
                case VTchar_END
                    % we got the END while escaped.
                    % process this packet
                    VTprocesspacket;
                    % clear the packet
                    VTpbufend = 0; % point to beginning
                    VTpackettype = 0; % type is zero
                case VTchar_BIN
                    % BIN = begin a new generic binary packet
                    % first dump any residuals to the text terminal
                    if VTpbufend >= 1
                        VTtextdump;
                    end                    
                    % next start the new packet
                    VTpbufend = 0; % point to beginning
                    VTpackettype = VTchar_BIN; % type is BIN
                case VTchar_TXT
                    % TXT = begin new generic text packet
                    % first dump any residuals to the text terminal
                    if VTpbufend >= 1
                        VTtextdump;
                    end                    
                    % next start the new packet                    
                    VTpbufend = 0; % point to beginning
                    VTpackettype = VTchar_TXT; % type is TXT
                case VTchar_MTE
                    % MTE = begin MATLAB text to evaluate
                    % first dump any residuals to the text terminal
                    if VTpbufend >= 1
                        VTtextdump;
                    end                    
                    % next start the new packet                    
                    VTpbufend = 0; % point to beginning
                    VTpackettype = VTchar_MTE; % type is MTE
                case VTchar_AUS
                    % AUS = begin MATLAB text to evaluate
                    % first dump any residuals to the text terminal
                    if VTpbufend >= 1
                        VTtextdump;
                    end                    
                    % next start the new packet                    
                    VTpbufend = 0; % point to beginning
                    VTpackettype = VTchar_AUS; % type is AUS         
                case VTchar_TRR
                    % TRR = Reset trace index
                    VTtraceindex = 0;
                    fprintf('Resetting Trace Index to zero\n');
                case VTchar_TRC
                    % TRC = Generic trace packet
                    % first dump any residuals to the text terminal
                    if VTpbufend >= 1
                        VTtextdump;
                    end                    
                    % next start the new packet                    
                    VTpbufend = 0; % point to beginning
                    VTpackettype = VTchar_TRC; % type is TRC                      
                otherwise
                    % Nondefined = error, drop the packet
                    VTpbufend = 0; % point to beginning
                    VTpackettype = 0; % type is zero
            end  
        end
%         VTpbuf(1:VTpbufend)
    end
end

    