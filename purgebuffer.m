while VTSER.NumBytesAvailable > 0
    read(VTSER,VTSER.NumBytesAvailable, 'uint8');
end