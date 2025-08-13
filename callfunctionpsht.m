% call function (called by timer) to grab and display sensor information

if ~exist('pt')
    pt = 1;
end

if pt==1 | pt==2 | pt==3
    % get peripheral sensor data
    getpsht; 

    % parse
    framenum = SerialReturn(1) + 256 * SerialReturn(2) + 65536 * SerialReturn(3);
    for w = 1:121
        val = SerialReturn(3 + w*2);
        if val > 128
            val = val - 256;
        end
        capqx(w) = val;
        val = SerialReturn(4 + w*2);
        if val > 128
            val = val - 256;
        end
        capqy(w) = val;    
    end
    capx=capqx;capy=capqy;
elseif pt==4
    % get peripheral sensor binary data
    getpsbin;
    % unpack 63x79 binary image
    BinImg = zeros(63,79);
    for row = 0:62
        for col = 0:78
            ndx = row * 10 + floor(col/8) + 1;
            binmask = 2 ^ mod(col,8);
            if bitand(SerialReturn(ndx) , binmask)
                BinImg(row,col) = 1;
            end
        end
    end        
            
end

% plot

switch pt
    case 1 % pt=1 does dot scatter plot
        figure(1);
        plot(capqx,capqy,'.');
        axis([-100,100,-100,100]); 
        grid;
    case 2 % pt=2 does linear plot
        figure(1);
        plot(capx,'b');
        hold on
        plot(capy,'r');
        axis([0,122,-100,100]);
        grid;
        hold off;
    case 3 % pt=3 does individual lines
        figure(1);
        plot(nc(2:6),-mc(2:6),'k');
        hold on
        plot(nc(2:6),-mc(2:6)+0.1*capx(2:6),'r');
        plot(nc(2:6),-mc(2:6)+0.1*capx(2:6),'r*');
        plot(nc(7:11),-mc(7:11),'k');
        plot(nc(7:11),-mc(7:11)+0.1*capx(7:11),'r');      
        plot(nc(7:11),-mc(7:11)+0.1*capx(7:11),'r*');   
        plot(nc(12:16),-mc(12:16),'k');
        plot(nc(12:16),-mc(12:16)+0.1*capx(12:16),'r');        
        plot(nc(12:16),-mc(12:16)+0.1*capx(12:16),'r*');
        plot(nc(17:21),-mc(17:21),'k');
        plot(nc(17:21),-mc(17:21)+0.1*capx(17:21),'r');           
        plot(nc(17:21),-mc(17:21)+0.1*capx(17:21),'r*'); 
        for rr=0:3
            rang = (26+rr*24):(26+rr*24+23);
            plot(nc(rang),-mc(rang)+0.1*capx(rang),'b');
            plot(nc(rang),-mc(rang)+0.1*capx(rang),'b.');
        end
        quiver(nc(1),-mc(1),capx(1),capy(1));
        grid;
        axis([0,80,-60,0]);
        hold off
    case 4 % pt=4 binary plot
        figure(1);
        imagesc(BinImg);
        colormap(gray);
        
end

% purge buffer
purgebuffer;

% send command if needed
if exist('upht')
    sendupht;
%     if upht
%         p1 = mod(upht,256);
%         p2 = mod(floor(upht/256),256);
%         p3 = floor(upht/65536);
%         SerialCommandString = [255,1,DeviceAddress,46,0,0,p2,p1,255,254];
%         fwrite(SER,SerialCommandString);
%         fprintf('upht %d -> %d %d\n',upht,p1,p2);
%         upht = 0;
%     end
end