function imageschex(H,shiftfirstrow)
% function imageschex(H,shiftfirstrow)
%
% Similar to imagesc but for hex array images. Essentially upsamples using
% 2x2 blocks and shifts every other row right by one.
%
% H = image to display
% shiftfirstrow = 1/0 whether or not first row is shifted right

[hm,hn] = size(H);
if mod(hm,2)
    hm = hm + 1;
    H(hm,:) = mean(mean(H(1:hm-1,:)));
end
H2 = ones(2*hm,2*hn+1) * mean(H(:));
if shiftfirstrow
    for m = 1:2:hm
        m2 = 2*m-1;
        for n = 1:hn
            n2 = 2*n-1;
            H2(m2+(0:1),n2+(1:2)) = H(m,n);
            H2(m2+(2:3),n2+(0:1)) = H(m+1,n);
        end
    end
else
    for m = 1:2:hm
        m2 = 2*m-1;
        for n = 1:hn
            n2 = 2*n-1;
            H2(m2+(0:1),n2+(0:1)) = H(m,n);
            H2(m2+(2:3),n2+(1:2)) = H(m+1,n);
        end
    end
end
imagesc(H2);