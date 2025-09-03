% MATLAB script to plot profiling data as stacked sections
%function plot_profiling_data()
    % Assuming profiling_acq0, profiling_acq1, profiling_acq2 are already loaded
    
    % Number of frames
    num_frames = length(profiling_acq0);
    frame_numbers = 0:(num_frames-1);
    
    % Normalize data so profiling_acq0(1) = 0
    base_value = profiling_acq0(1);
    acq0_norm = profiling_acq0 - base_value;
    acq1_norm = profiling_acq1 - base_value;
    acq2_norm = profiling_acq2 - base_value;
    
    % Calculate time spent in each section
    % Section 1: profStAcq0 to profStAcq1 (acquisition time)
    section1 = acq1_norm - acq0_norm;
    
    % Section 2: profStAcq1 to profStAcq2 (processing time)
    section2 = acq2_norm - acq1_norm;
    
    % Section 3: profStAcq2 to next profStAcq0 (overhead/other)
    % For the last frame, we'll use the average duration
    section3 = zeros(size(acq0_norm));
    for i = 1:(num_frames-1)
        section3(i) = acq0_norm(i+1) - acq2_norm(i);
    end
    section3(end) = mean(section3(1:end-1)); % Use average for last frame
    
    % Create stacked data for area plot
    stacked_data = [section1', section2', section3'];
    
    % Create the plot
    figure('Position', [100, 100, 1200, 800]);
    
    % Stacked area plot
    area(frame_numbers, stacked_data, 'LineStyle', 'none');
    
    % Customize colors
    colormap([0.2 0.6 0.8;    % Blue for acquisition
              0.8 0.4 0.2;    % Orange for processing
              0.6 0.6 0.6]);  % Gray for overhead
    
    % Add labels and title
    xlabel('Frame Number');
    ylabel('Time (microseconds)');
    title('Profiling Timeline: Time Spent in Different Code Sections');
    
    % Add legend
    legend({'Acquisition (profStAcq0 → profStAcq1)', ...
            'Processing (profStAcq1 → profStAcq2)', ...
            'Overhead/Other (profStAcq2 → next profStAcq0)'}, ...
           'Location', 'northwest');
    
    grid on;
    
    % Set axis limits
    xlim([0, num_frames-1]);
    
    % Calculate and display statistics
    avg_acquisition = mean(section1);
    avg_processing = mean(section2);
    avg_overhead = mean(section3);
    total_avg = avg_acquisition + avg_processing + avg_overhead;
    
    fprintf('=== PROFILING STATISTICS ===\n');
    fprintf('Average Acquisition Time: %.2f μs (%.1f%%)\n', avg_acquisition, (avg_acquisition/total_avg)*100);
    fprintf('Average Processing Time:  %.2f μs (%.1f%%)\n', avg_processing, (avg_processing/total_avg)*100);
    fprintf('Average Overhead Time:    %.2f μs (%.1f%%)\n', avg_overhead, (avg_overhead/total_avg)*100);
    fprintf('Total Average Frame Time: %.2f μs\n', total_avg);
    fprintf('Estimated Frame Rate:     %.1f FPS\n', 1000000/total_avg);
    
    % Create a second figure showing the raw timing values
    figure('Position', [100, 100, 1200, 400]);
    plot(frame_numbers, acq0_norm, 'b-', 'LineWidth', 1.5, 'DisplayName', 'profStAcq0 (normalized)');
    hold on;
    plot(frame_numbers, acq1_norm, 'r-', 'LineWidth', 1.5, 'DisplayName', 'profStAcq1 (normalized)');
    plot(frame_numbers, acq2_norm, 'g-', 'LineWidth', 1.5, 'DisplayName', 'profStAcq2 (normalized)');
    hold off;
    
    xlabel('Frame Number');
    ylabel('Normalized Time (microseconds)');
    title('Raw Profiling Timestamps (Normalized)');
    legend('Location', 'northwest');
    grid on;
    xlim([0, num_frames-1]);
%end