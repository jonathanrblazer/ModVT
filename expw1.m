W0 = W{1};
for f=1:127
    Diff = W{f+1}-W{f};
    figure(1);
    imagesc(Diff);
    figure(2);
    W0 = W0 + 0.02 * (W{f} - W0);
    Diff2 = W{f}-W0;
    imagesc(Diff2);
    pause(0.1);
end