% scr001 - script 001, used to display stereo images and
% stereo disparity information after calibration has been 
% defined or computed.
if exist('showdistance')==0
    showdistance = 0;
    % NOTE: distance showing is not implemented yet it seems
end
if exist('targethistory')==0
    targethistory = 5;
end
if exist('showcalibtemp')==0
    showcalibtemp = 1;
end
if exist('fontscale')==0
    fontscale = 1;
end
if exist('spacescale')==0
    spacescale = 1;
end


B = 0.05; % stereo baseline in meters
f = 1800; % focal length in microns
Bf = B * f;
Dcal = 5.0; % calibration distance in meters
dcal = (Bf / Dcal);
pixpitch = 25; % pixel pitch in microns

figure(1);
imagesc(-IMG1);
colormap(gray);
for m = 1:length(ST)
    if STConf(m) == 255
        colorval = 'red';
    else
        colorval = 'cyan';
    end
    workingdisp = round(ST(m) * 100) / 100;
    workingdisppos = (workingdisp >= 0);
    if showdistance
        workingdisp = Bf / (dcal + workingdisp * pixpitch);
        if workingdisp < 0.0
            if workingdisppos
                workingdisp = 0;
            else
                workingdisp = 9.99;
            end
        elseif workingdisp > 9.98
            workingdisp = 9.98;
        end
    end
    workingdisp = round(workingdisp * 100) / 100;
   
    text(STCN(m),STCM(m),num2str(workingdisp),'Color',colorval,'HorizontalAlignment','center','FontSize',12*fontscale);
    outstr = sprintf('std%d  var%d',BVstd(m),BVvar(m));
    text(STCN(m),STCM(m)+2*spacescale,outstr,'Color','green','HorizontalAlignment','center','FontSize',6*fontscale);
    outstr = sprintf('m%4.2f  M%4.2f  z%5.3f  r%5.3f',BVmd(m),BVmatch(m),BVc0(m),BVcr(m));
    text(STCN(m),STCM(m)+3*spacescale,outstr,'Color','green','HorizontalAlignment','center','FontSize',6*fontscale);
    binstr = dec2bin(STConf(m));
    outstr = sprintf('(v)SMmrzvs  %s',binstr);
    text(STCN(m),STCM(m)+4*spacescale,outstr,'Color','green','HorizontalAlignment','center','FontSize',6*fontscale);
    if showcalibtemp
        % outstr = num2str(SThist(m));
        STtemp(m) = round(STtemp(m) * 100) / 100;
        outstr = sprintf('%f   %d',STtemp(m),SThist(m));
        if SThist(m) >= targethistory
            text(STCN(m),STCM(m)+5*spacescale,outstr,'Color','yellow','HorizontalAlignment','center','FontSize',8*fontscale);
        else
            text(STCN(m),STCM(m)+5*spacescale,outstr,'Color','red','HorizontalAlignment','center','FontSize',8*fontscale);
        end
    end % if showcalibtemp
    sgtitle('Debugmode 102,103', 'Color', 'r', 'FontSize', 14);
end % for m