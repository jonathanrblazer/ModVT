% displaySensorWindows
% Create figure with correct dimensions and STORE ITS HANDLE
debugmode(60); pause(1);
hFig = figure('Name', 'Sensor Window Visualization', 'NumberTitle', 'off');

% EXPLICITLY CREATE AXES and store its handle
hAx = axes(hFig); % This ensures the axes exists
hold(hAx, 'on');
axis(hAx, 'equal');
axis(hAx, [0 288 0 272]);  % [xmin xmax ymin ymax]
set(hAx, 'YDir', 'reverse');  % Match image coordinate system (origin at top-left)
grid(hAx, 'on');
xlabel(hAx, 'Columns (0-287)');
ylabel(hAx, 'Rows (0-271)');
%title(hAx, 'Sensor Window Visualization');

% Draw the full sensor area
rectangle(hAx, 'Position', [0, 0, 288, 272], ...
          'EdgeColor', 'k', 'LineWidth', 2, ...
          'FaceColor', 'none', 'LineStyle', '-');
text(hAx, 144, -10, 'Full Sensor Area (272x288)', ...
     'HorizontalAlignment', 'center', 'FontSize', 10);

% Check if we have full FPN window data
if exist('FPN_ANCHOR', 'var') && exist('FPN_SIZE', 'var')
    % Draw full FPN window (in blue)
    fpn_x = FPN_ANCHOR(2);  % column
    fpn_y = FPN_ANCHOR(1);  % row
    fpn_w = FPN_SIZE(2);    % columns
    fpn_h = FPN_SIZE(1);    % rows
    
    rectangle(hAx, 'Position', [fpn_x, fpn_y, fpn_w, fpn_h], ...
              'EdgeColor', 'b', 'LineWidth', 2, ...
              'FaceColor', 'none', 'LineStyle', '-');
    text(hAx, fpn_x + fpn_w/2, fpn_y + fpn_h/2, 'FPN', ...
         'Color', 'b', 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
end

% Check if we have acquisition windows
if exist('NUM_WINDOWS', 'var')
    % Define colors for different windows
    colors = ['r', 'g', 'm', 'c', 'y'];
    
    for w = 1:NUM_WINDOWS
        % Get window parameters
        anchor = eval(sprintf('W%d_ANCHOR', w));
        size = eval(sprintf('W%d_SIZE', w));
        skip = eval(sprintf('W%d_SKIP', w));
        
        % Calculate window coordinates
        win_x = anchor(2);  % column
        win_y = anchor(1);  % row
        win_w = size(2);    % columns
        win_h = size(1);    % rows
        
        % Draw window rectangle
        rectangle(hAx, 'Position', [win_x, win_y, win_w, win_h], ...
                  'EdgeColor', colors(mod(w-1, length(colors))+1), ...
                  'LineWidth', 2, 'FaceColor', 'none');
        
        % Draw skip pattern indicators
        if skip(1) > 1 || skip(2) > 1
            for r = 0:skip(1):win_h-1
                for c = 0:skip(2):win_w-1
                    rectangle(hAx, 'Position', [win_x+c, win_y+r, 1, 1], ...
                              'FaceColor', colors(mod(w-1, length(colors))+1));
                end
            end
        end
        
        % Add window label
        text(hAx, win_x + win_w/2, win_y + win_h/2, sprintf('Win %d', w), ...
             'Color', colors(mod(w-1, length(colors))+1), ...
             'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    end
end

% Add legend (NOT WORKING SO COMMENTED OUT)
% legend_items = {'Full Sensor'};
% if exist('FPN_ANCHOR', 'var')
%     legend_items{end+1} = 'FPN Window';
% end
% if exist('NUM_WINDOWS', 'var')
%     for w = 1:NUM_WINDOWS
%         legend_items{end+1} = sprintf('Acq Window %d', w);
%     end
% end
% legend(hAx, legend_items, 'Location', 'bestoutside');

hold(hAx, 'off');
