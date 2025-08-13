% VTtimerCallback.m - Robust serial monitor (script version)
global VTSER tim VTserialname gVTups last_valid_time;

% Initialize persistent-like variables
if ~exist('retry_count', 'var') || isempty(retry_count)
    retry_count = 0;
end
if ~exist('last_valid_time', 'var') || isempty(last_valid_time)
    last_valid_time = tic;
end

% ===== MAIN CONNECTION CHECK =====
try
    % Fast path - skip checks if connection is healthy
    if exist('VTSER', 'var') && isvalid(VTSER) && strcmp(VTSER.Status, 'open')
        % parse any serial
        VTparseserial;
        
        % send ups command
        if exist('gVTups', 'var')
            if (gVTups(1))
                for j = 1:length(gVTups)
                    fwrite(VTSER,round(gVTups(j)));
                end
            end
        end
        gVTups = 0;
        return; % Exit early if healthy
    end
catch
    % Force into disconnection handling
    clear VTSER;
end

% ===== DISCONNECTION HANDLING =====
retry_count = retry_count + 1;

% Throttle retries (attempt every 2 seconds at 20Hz)
if mod(retry_count, 40) == 1
    fprintf('[%s] Reconnecting attempt %d...\n', datestr(now), ceil(retry_count/40));
    
    % Cleanup old connection
    if exist('VTSER', 'var') && isvalid(VTSER)
        delete(VTSER);
        clear VTSER;
    end
    
    % Attempt reconnection
    try
        availablePorts = serialportlist("available");
        if ismember(VTserialname, availablePorts)
            VTSER = serialport(VTserialname, 115200);
            configureTerminator(VTSER, "CR/LF");
            fprintf('[%s] Successfully reconnected\n', datestr(now));
            retry_count = 0;
            last_valid_time = tic;
        else
            fprintf('Port %s not available\n', VTserialname);
        end
    catch ME
        fprintf('Reconnection failed: %s\n', ME.message);
    end
end

% Emergency stop after 10s of failures
if retry_count >= 200
    stop(tim);
    error('VTserial:ConnectionLost', 'Permanent connection loss');
end