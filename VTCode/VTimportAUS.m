% VTimportAUS
%
% imports the packet VTpbuf(1:VTpbufend) to a 1D or 2D array of unsigned
% shorts

% array name is first eight bytes
VTarrayname = VTpbuf(1:8);

% array width is bytes 9 and 10, little endian
VTarraywidth = VTpbuf(10) * 256 + VTpbuf(9);
if VTarraywidth == 0
    VTarraywidth = 1;
end

% estimate array length from packet length
VTarraylength = ceil((VTpbufend - 10) / (2 * VTarraywidth));

% pre-allocate import array
VTia = zeros(VTarraylength,VTarraywidth);

% import array
VTndx = 0; % raster index of array
for VTic = 11:2:VTpbufend-1
    % extract array row and column
    VTr = floor(VTndx / VTarraywidth);
    VTc = mod(VTndx , VTarraywidth);
    % extract (signed) short
    VTsval = VTpbuf(VTic+1) * 256 + VTpbuf(VTic);
    if VTsval >= 32768
        VTsval = VTsval - 65536;
    end
    % store to array
    VTia(VTr+1,VTc+1) = VTsval;
%    fprintf('VTndx = %3d, VTic = %3d, VTr = %3d, VTc = %3d, VTsval = %d\n',VTndx,VTic,VTr,VTc,VTsval);
    % increment index
    VTndx = VTndx + 1;
end
%VTpbuf(1:VTpbufend)

% copy import array to official array
VTes = sprintf('%s = VTia;',VTarrayname);
fprintf('VTimportAUS: %s\n',VTes);
eval(VTes);