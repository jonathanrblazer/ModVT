function analyze_profiling_1d(profiling_1d)
    % MATLAB script to analyze 1D profiling data with first value normalized to 0
    % profiling_1d = [acq0, acq1, acq2, acq0, acq1, acq2, ...]
    
    % Check if we have complete frames
    num_values = length(profiling_1d);
    num_frames = floor(num_values / 3);
    remaining_values = mod(num_values, 3);
    
    if remaining_values ~= 0
        fprintf('Warning: Incomplete data. %d values remaining after %d complete frames.\n', ...
                remaining_values, num_frames);
        % Use only complete frames
        profiling_1d = profiling_1d(1:num_frames*3);
        num_values = num_frames * 3;
    end
    
    fprintf('Analyzing %d complete frames (%d total values)\n', num_frames, num_values);
    
    % NORMALIZE: Set first value to 0, adjust all others relative to it
    base_value = profiling_1d(1);
    profiling_1d_normalized = profiling_1d - base_value;
    
    % Reshape into separate arrays for each timing point
    profiling_reshaped = reshape(profiling_1d_normalized, 3, num_frames)';
    acq0_norm = profiling_reshaped(:, 1);
    acq1_norm = profiling_reshaped(:, 2);
    acq2_norm = profiling_reshaped(:, 3);
    
    % Create data index for plotting
    data_index = 1:num_values;
    
    % Create the main plot with disconnected markers (NORMALIZED)
    figure('Position', [100, 100, 1400, 1000]);
    
    % Subplot 1: All normalized data points with different markers
    subplot(3, 2, 1);
    hold on;
    
    % Plot each type with different markers and colors
    plot(data_index(1:3:end), profiling_1d_normalized(1:3:end), 'b+', 'MarkerSize', 8, 'LineWidth', 1.5);
    plot(data_index(2:3:end), profiling_1d_normalized(2:3:end), 'ro', 'MarkerSize', 6, 'LineWidth', 1.5);
    plot(data_index(3:3:end), profiling_1d_normalized(3:3:end), 'gx', 'MarkerSize', 8, 'LineWidth', 1.5);
    
    hold off;
    xlabel('Data Index (1D array position)');
    ylabel('Normalized Time (microseconds)');
    title('All Profiling Data Points (Normalized: first value = 0)');
    legend('profStAcq0', 'profStAcq1', 'profStAcq2', 'Location', 'best');
    grid on;
    
    % Subplot 2: Separated by frame with lines (NORMALIZED)
    subplot(3, 2, 2);
    hold on;
    
    frame_numbers = 1:num_frames;
    plot(frame_numbers, acq0_norm, 'b-+', 'LineWidth', 1.5, 'MarkerSize', 6);
    plot(frame_numbers, acq1_norm, 'r-o', 'LineWidth', 1.5, 'MarkerSize', 6);
    plot(frame_numbers, acq2_norm, 'g-x', 'LineWidth', 1.5, 'MarkerSize', 6);
    
    hold off;
    xlabel('Frame Number');
    ylabel('Normalized Time (microseconds)');
    title('Normalized Values by Frame');
    legend('profStAcq0', 'profStAcq1', 'profStAcq2', 'Location', 'best');
    grid on;
    
    % Subplot 3: Time differences (durations) - Absolute values
    subplot(3, 2, 3);
    hold on;
    
    % Calculate durations from original (non-normalized) data
    profiling_original_reshaped = reshape(profiling_1d, 3, num_frames)';
    acq0_orig = profiling_original_reshaped(:, 1);
    acq1_orig = profiling_original_reshaped(:, 2);
    acq2_orig = profiling_original_reshaped(:, 3);
    
    acquisition_time = acq1_orig - acq0_orig;
    processing_time = acq2_orig - acq1_orig;
    
    plot(frame_numbers, acquisition_time, 'b-+', 'LineWidth', 1.5, 'MarkerSize', 6);
    plot(frame_numbers, processing_time, 'r-o', 'LineWidth', 1.5, 'MarkerSize', 6);
    
    hold off;
    xlabel('Frame Number');
    ylabel('Duration (microseconds)');
    title('Absolute Time Durations');
    legend('Acquisition (acq1 - acq0)', 'Processing (acq2 - acq1)', 'Location', 'best');
    grid on;
    
    % Subplot 4: Cumulative time progression
    subplot(3, 2, 4);
    hold on;
    
    % Calculate cumulative time from start of each frame
    cumulative_time = zeros(num_frames, 3);
    for i = 1:num_frames
        cumulative_time(i, 1) = 0;  % acq0 is reference
        cumulative_time(i, 2) = acquisition_time(i);  % acq1 relative to acq0
        cumulative_time(i, 3) = acquisition_time(i) + processing_time(i);  % acq2 relative to acq0
    end
    
    plot(frame_numbers, cumulative_time(:, 1), 'b-+', 'LineWidth', 1.5, 'MarkerSize', 6);
    plot(frame_numbers, cumulative_time(:, 2), 'r-o', 'LineWidth', 1.5, 'MarkerSize', 6);
    plot(frame_numbers, cumulative_time(:, 3), 'g-x', 'LineWidth', 1.5, 'MarkerSize', 6);
    
    hold off;
    xlabel('Frame Number');
    ylabel('Cumulative Time from Frame Start (microseconds)');
    title('Cumulative Time Progression per Frame');
    legend('acq0 (start)', 'acq1 (acq done)', 'acq2 (proc done)', 'Location', 'best');
    grid on;
    
    % Subplot 5: Frame-to-frame intervals
    subplot(3, 2, 5);
    
    if num_frames > 1
        % Calculate frame intervals (time between acq0 of consecutive frames)
        frame_intervals = acq0_orig(2:end) - acq0_orig(1:end-1);
        frame_interval_numbers = 1:(num_frames-1);
        
        plot(frame_interval_numbers, frame_intervals, 'k-s', 'LineWidth', 1.5, 'MarkerSize', 6);
        xlabel('Frame Interval Number');
        ylabel('Frame Interval (microseconds)');
        title('Time Between Consecutive Frames');
        grid on;
        
        avg_frame_time = mean(frame_intervals);
        hold on;
        plot(xlim, [avg_frame_time avg_frame_time], 'r--', 'LineWidth', 2);
        legend('Frame intervals', sprintf('Average: %.1f μs', avg_frame_time), 'Location', 'best');
    else
        text(0.5, 0.5, 'Need at least 2 frames for interval analysis', ...
             'HorizontalAlignment', 'center', 'FontSize', 12);
        axis off;
    end
    
    % Subplot 6: Statistics
    subplot(3, 2, 6);
    
    % Calculate statistics
    stats = {
        'Acquisition', mean(acquisition_time), std(acquisition_time), min(acquisition_time), max(acquisition_time);
        'Processing', mean(processing_time), std(processing_time), min(processing_time), max(processing_time);
    };
    
    if num_frames > 1
        stats = [stats; {
            'Frame Interval', mean(frame_intervals), std(frame_intervals), min(frame_intervals), max(frame_intervals);
        }];
    end
    
    % Display statistics as text
    text(0.05, 0.95, '=== PROFILING STATISTICS ===', 'FontWeight', 'bold');
    y_pos = 0.85;
    for i = 1:size(stats, 1)
        text(0.05, y_pos, sprintf('%s: %.1f ± %.1f μs [%.1f, %.1f]', ...
             stats{i,1}, stats{i,2}, stats{i,3}, stats{i,4}, stats{i,5}));
        y_pos = y_pos - 0.12;
    end
    
    % Add FPS calculation if available
    if num_frames > 1
        avg_fps = 1000000 / avg_frame_time;
        text(0.05, y_pos, sprintf('Frame Rate: %.1f FPS', avg_fps), 'FontWeight', 'bold');
    end
    
    axis off;
    title('Statistical Summary');
    
    % Print statistics to console
    fprintf('\n=== PROFILING STATISTICS (NORMALIZED ANALYSIS) ===\n');
    fprintf('Original first value: %.1f μs (now normalized to 0)\n', base_value);
    for i = 1:size(stats, 1)
        fprintf('%14s: %.1f ± %.1f μs, range: [%.1f, %.1f] μs\n', ...
                stats{i,1}, stats{i,2}, stats{i,3}, stats{i,4}, stats{i,5});
    end
    
    if num_frames > 1
        fprintf('%14s: %.1f FPS\n', 'Frame Rate', avg_fps);
    end
end