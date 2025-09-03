% Alternative: Bar chart version
%function plot_profiling_bars()
    % Number of frames
    num_frames = length(profiling_acq0);
    frame_numbers = 1:num_frames;
    
    % Normalize data
    base_value = profiling_acq0(1);
    acq0_norm = profiling_acq0 - base_value;
    acq1_norm = profiling_acq1 - base_value;
    acq2_norm = profiling_acq2 - base_value;
    
    % Calculate time spent in each section
    section1 = acq1_norm - acq0_norm;
    section2 = acq2_norm - acq1_norm;
    
    % For overhead, we need to handle the last frame specially
    section3 = zeros(size(acq0_norm));
    for i = 1:(num_frames-1)
        section3(i) = acq0_norm(i+1) - acq2_norm(i);
    end
    section3(end) = mean(section3(1:end-1));
    
    % Create bar chart
    figure('Position', [100, 100, 1200, 800]);
    bar_data = [section1', section2', section3'];
    h = bar(frame_numbers, bar_data, 'stacked');
    
    % Customize colors
    h(1).FaceColor = [0.2 0.6 0.8];  % Blue for acquisition
    h(2).FaceColor = [0.8 0.4 0.2];  % Orange for processing  
    h(3).FaceColor = [0.6 0.6 0.6];  % Gray for overhead
    
    xlabel('Frame Number');
    ylabel('Time (microseconds)');
    title('Time Distribution Per Frame');
    legend({'Acquisition', 'Processing', 'Overhead/Other'}, 'Location', 'northwest');
    grid on;
    
    % Add average lines
    hold on;
    plot(xlim, [mean(section1) mean(section1)], 'b--', 'LineWidth', 2);
    plot(xlim, [mean(section1)+mean(section2) mean(section1)+mean(section2)], 'r--', 'LineWidth', 2);
    plot(xlim, [mean(section1)+mean(section2)+mean(section3) mean(section1)+mean(section2)+mean(section3)], 'k--', 'LineWidth', 2);
    hold off;
%end