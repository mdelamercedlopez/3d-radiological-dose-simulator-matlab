% 3D Radiological Dose & ALARA Zoning Simulator
clc;
clear all;
close all;

% 1. NUMBER OF BARRELS
N = input('Enter the number of barrels in the zone: ');
while N <= 0
    N = input('Please enter a valid number of barrels (> 0): ');
end

% Initialize matrices to store barrel data
barrelData = zeros(N, 3);       % [X, Y, Dose]
barrelDimensions = zeros(N, 3); % [Height, Diameter, Volume]

% 2. USER INPUT & 2D COLLISION DETECTION
for i = 1:N
    fprintf('\n--- Barrel %d ---\n', i);
    barrelDimensions(i, 1) = input(['Enter the height of barrel ' num2str(i) ' (m): ']);
    barrelDimensions(i, 2) = input(['Enter the diameter of barrel ' num2str(i) ' (m): ']);
    barrelDimensions(i, 3) = ((pi * barrelDimensions(i, 2)^2) / 4) * barrelDimensions(i, 1);
    
    valid_position = false;
    while ~valid_position
        barrelData(i, 1) = input(['Enter the X coordinate of barrel ' num2str(i) ' (m): ']);
        barrelData(i, 2) = input(['Enter the Y coordinate of barrel ' num2str(i) ' (m): ']);
        collision = false;
        
        for k = 1:(i-1)
            % Check for geometric collision with existing barrels
            distance = sqrt((barrelData(k, 1) - barrelData(i, 1))^2 + (barrelData(k, 2) - barrelData(i, 2))^2);
            if distance < (barrelDimensions(i, 2)/2 + barrelDimensions(k, 2)/2)
                collision = true;
                disp('Collision detected! Please enter new coordinates.');
                break;
            end
        end
        
        valid_position = ~collision;
    end
    
    barrelData(i, 3) = input(['Enter the reference dose of barrel ' num2str(i) ' (mSv): ']);
end

% 3. DISPLAY SUMMARY TABLES
disp(' ');
disp('Barrel Data (X [m], Y [m], Reference Dose [mSv]):');
disp(barrelData);
disp('Barrel Dimensions (Height [m], Diameter [m], Volume [m^3]):');
disp(barrelDimensions);

% 4. CONTAINMENT ZONE GRID (20m x 20m) & DOSE SUPERPOSITION
x_zone = -10:0.1:10;
y_zone = -10:0.1:10;
[X, Y] = meshgrid(x_zone, y_zone);

Total_Dose = zeros(size(X));

for i = 1:N
    % Inverse-square law with vertical reference offset (height + 1 m)
    r_2 = (X - barrelData(i, 1)).^2 + (Y - barrelData(i, 2)).^2 + (barrelDimensions(i, 1) + 1)^2;
    Total_Dose = Total_Dose + (barrelData(i, 3) ./ r_2);
end

% 5. 3D ISODOSE SURFACE & CONTOUR PLOTTING
figure;
surfc(X, Y, Total_Dose);
shading interp;
colormap("turbo");
cb = colorbar('northoutside');
cb.Label.String = 'Total Dose (mSv)';

title('3D Radiological Dose Distribution & Isodose Contours (ALARA Zoning)');
xlabel('X Position (m)');
ylabel('Y Position (m)');
zlabel('Total Dose (mSv)');
grid on;

