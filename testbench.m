% testbench for testing import

% generic binary
BIN1 = [VTchar_ESC,VTchar_BIN,25,26,27,27,28,29,VTchar_ESC,VTchar_END];

% generic text packet
TXT1 = [VTchar_ESC,VTchar_TXT,'Howdy doody!',VTchar_ESC,VTchar_END];

% evaluate string with MTE
MTE1 = [VTchar_ESC,VTchar_MTE,'magic(5)',VTchar_ESC,VTchar_END];

% evaluate US array with AUS
nam = '      HI'; % MUST be eight characters
wid1 = 0; % high and low bytes of width
wid0 = 2;
AUS1 = [VTchar_ESC,VTchar_AUS,nam,wid0,wid1,1,0,1,1,5,6,7,8,VTchar_ESC,VTchar_END];

% evaluate BIN
VTtestinput = BIN1;
VTparseserial;

% evaluate TXT
VTtestinput = TXT1;
VTparseserial;

% evaluate MTE
VTtestinput = MTE1;
VTparseserial;

% evaluate AUS
VTtestinput = AUS1;
VTparseserial;

% reset trace
VTtestinput = [VTchar_ESC,VTchar_TRR];
VTparseserial;

% send trace
VTtestinput = [VTchar_ESC,VTchar_TRC,10,0,3,4,5,VTchar_ESC,VTchar_END];
VTparseserial;
VTtestinput = [VTchar_ESC,VTchar_TRC,VTchar_ESC,VTchar_END];
VTparseserial;
VTtestinput = [VTchar_ESC,VTchar_TRC,4,VTchar_ESC,VTchar_END];
VTparseserial;
VTtestinput = [VTchar_ESC,VTchar_TRC,15,0,VTchar_ESC,VTchar_END];
VTparseserial;
VTtestinput = [VTchar_ESC,VTchar_TRC,20,0,2,4,6,8,VTchar_ESC,VTchar_END];
VTparseserial;

