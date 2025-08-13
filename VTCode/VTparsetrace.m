% VTparsetrace - Parses trace buffer into text file
filename = 'trace.txt';
linenumberbytes = 2;

tfid = fopen(filename,'w');
fprintf(tfid,'Trace File: %d entries, parsed with %d-byte line numbers\n',VTtraceindex,linenumberbytes);
for j = 1:VTtraceindex
    % get input vector
    invec = VTtrace{j};
    % print index
    fprintf(tfid,'%4d ',j);
    % now we parse, depending on number of bytes used to define line number
    % note that for now we assume 2 bytes, but add as appropriate
    if linenumberbytes == 2
        if length(invec) < 2
            fprintf(tfid,'Insufficient data received:');
            for k = 1:length(invec)
                fprintf(tfid,' %d',invec(k));
            end
        else
            linenumber = invec(1) + 256 * invec(2);
            fprintf(tfid,'%5d:',linenumber);
            for k = 3:length(invec)
                fprintf(tfid,' %d',invec(k));
            end
        end
    end
    % end line
    fprintf(tfid,'\n');
end
fclose(tfid);