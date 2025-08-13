% VTcallcycle - one cycle called by timer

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