% VTprocesspacket
%
% processes the packet in VTpbuf

if VTpbufend == 0
    fprintf('ERROR empty packet\n');
else
    switch VTpackettype
        case 0 % outside regular packet
            fprintf('NON: ');
            for j = 1:VTpbufend
                fprintf(' %d',VTpbuf(j));
            end
            fprintf('\n');
        case VTchar_BIN % generic binary
            fprintf('BIN: ');
%             for j = 1:VTpbufend
%                 fprintf(' %d',VTpbuf(j));
%             end
            BIN = VTpbuf(1:VTpbufend);
            fprintf('\n');            
        case VTchar_TXT % generic text
            fprintf('TXT: ');
            for j = 1:VTpbufend
                fprintf('%c',VTpbuf(j));
            end
            fprintf('\n');            
        case VTchar_MTE % MATLAB text to evaluate
            %fprintf('MTE: %s\n',VTpbuf(1:VTpbufend));
            VTes = sprintf('%s',VTpbuf(1:VTpbufend));
            try
                eval(VTes);
            catch ME
                fprintf('Failed to evaluate: "%s". Reason: %s\n', VTes, ME.message);
            end
        case VTchar_AUS % Array of Unsigned Shorts
            if VTpbufend >= 7
                VTimportAUS; % call script to import
            else
                fprintf('Error importing AUS packet- too short\n');
            end
        case VTchar_TRC % generic trace packet
            % increment index
            VTtraceindex = VTtraceindex + 1;
            % store
            if VTpbufend
                VTtrace{VTtraceindex} = VTpbuf(1:VTpbufend);
            else
                VTtrace{VTtraceindex} = [];
            end
        otherwise
            fprintf('ERROR unknown packet type %d\n',VTpackettype);
    end
end