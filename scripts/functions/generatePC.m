function output = generatePC(D, choice)
    % generatePC Generates a point cloud based on the given diameter and choice.
    %
    %   output = generatePC(D, choice)
    %
    % Inputs:
    %   D      - Diameter of the circle.
    %   choice - A string specifying which point cloud to output ('PC1', 'PC2', or 'PC3').
    %
    % Outputs:
    %   output - The selected point cloud matrix.
    
    % Calculate the radius
    r = D / 2;
    offset = 1;
    angles_deg = [offset, offset + 120, offset + 240];
    
    % Original brick and centers
    Original_brick = ([0 0 0; 1 0 0; 1 1 0; 0 1 0; 0 0 1; 1 0 1; 1 1 1; 0 1 1]-[0.5 0.5 0.5])*D;
    Original_brick_centers = [1 0 0; 0 1 0; 0 0 1; -1 0 0; 0 -1 0; 0 0 -1] * [r];
    
    % Convert angles to radians
    angles_rad = deg2rad(angles_deg);
    
    % Calculate the x, y, and z coordinates for each angle
    x_coords = r * cos(angles_rad);
    y_coords = r * sin(angles_rad);
    z_coords = angles_rad * 0;
    
    % Define vertices for each configuration
    vertices = [[x_coords x_coords]', [y_coords y_coords]', ([z_coords - r z_coords + r])'];
    vertices2 = [[x_coords x_coords]', ([z_coords - r z_coords + r])', [y_coords y_coords]'];
    vertices3 = [([z_coords - r z_coords + r])', [x_coords x_coords]', [y_coords y_coords]'];
    
    % Define the point clouds
    PC1 = [vertices; vertices2; vertices3; (Original_brick * 0.999)];
    PC2 = [(Original_brick * 0.999); Original_brick_centers];
    PC3 = [Original_brick];
    
    % Select the output based on the choice
    switch choice
        case 'PC1'
            output = PC1;
        case 'PC2'
            output = PC2;
        case 'PC3'
            output = PC3;
        otherwise
            error('Invalid choice. Please choose ''PC1'', ''PC2'', or ''PC3''.');
    end
end

% Example usage:
% result = generatePC(1, 'PC1');
% disp(result);