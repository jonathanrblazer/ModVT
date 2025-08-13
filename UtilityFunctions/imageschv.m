function imageschv(HV,anchorrow,anchorcol,hfirst)
% function imageschv(HV,anchorrow,anchorcol,hfirst)
%
% renders an HV image, assuming 8 pixels per rectangle.
% HV is the source HV image
% anchorrow = physical chip row anchor, zero for first row
% anchorcol = physical chip column anchor, zero for first column
% hfirst is 1 if the top-left physical field comprises H (horizontal) pixels.
% (hfirst = 1 for PiedmontH)
%
% NOTE: this function assumes that the column anchor is at the start of
% an 8-pixel field e.g. the column anchor is divisible by 8

[hm,hn]=size(HV);
D = ones(hm*8,hn) * mean(HV(:)); % D is the display image

for m = 0:hm-1
    for n = 0:hn-1
        ish = mod( anchorrow+m + floor((anchorcol+n)/8) + hfirst , 2 ); % whether current pixel is an H pixel
        pix8 = mod(n,8); % which of 8 pixels in field this is
        if ish
            % this is a horizontal pixel; render as appropriate
            m1 = m * 8 + pix8 + 1;
            n1 = 8 * floor(n/8) + 1;
            n2 = n1 + 7;
            D(m1,n1:n2) = HV(m+1,n+1);
        else
            % this is a vertical pixel; render as appropriate
            m1 = m * 8 + 1;
            m2 = m1 + 7;
            n1 = n + 1;
            D(m1:m2,n1) = HV(m+1,n+1);
        end
    end
end

imagesc(D);
