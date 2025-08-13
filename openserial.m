% opens serial and sets initial default rate

seriallist
BaudRate = 115200
SER = serial('COM5','BaudRate',BaudRate);
SER.InputBufferSize = 2048;
fopen(SER);
DeviceAddress = 36;

