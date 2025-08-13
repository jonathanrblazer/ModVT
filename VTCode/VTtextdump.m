% VTtextdump
%
% text terminal dump

fprintf('OUT_OF_PACKET: ');
for j = 1:VTpbufend
    fprintf('%c',VTpbuf(j));
end
fprintf(' VALUES: ');
for j = 1:VTpbufend
    fprintf(' %d',VTpbuf(j));
end
fprintf('\n');     