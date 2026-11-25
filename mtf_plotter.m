clear;
clc;
close all

iter_values= [1,5,10,25,50];

data_path = "";
num_of_recordings = 300;

[data, ~] = loadData(data_path,num_of_recordings);

params.ref_image_path= "measurement_data\\gamma\\LEGO_0812.gamma_test.1.png";
params.ref_line_integral= [0, 2, 4, 5.9, 7.8, 9.8];
params.ref_bbox = cat(3, ...
    [122 232; 94 229], ...
    [372 442; 327 551], ...
    [501 569; 329 542], ...
    [613 680; 321 542], ...
    [715 781; 317 540], ...
    [829 883; 308 542]);

data = beam_hardening_corr(data, params);

mtf = [];
freq = [];

figure()
hold on
ylim([0,1.1])
legend("Iterácós szám: " + string(iter_values))
ylabel("MTF [-]")
xlabel("Térfrekvencia [vp/mm]")

params.recon_angle_offset= 0;
params.recon_center_offset= 7;
params.pixel_size_at_detector= 0.0742;
params.pixel_size_at_target= 0.02841726618705;
params.detector_target_distance= 360;
params.voxel_size=0.02;
params.voxel_coutnt= [400,400,800];

params.save_path = "output_data\\test001";

for i = iter_values

    params.algo = "SIRT3D_CUDA";
    params.iter = i;

    rec = recon3d(data, params);

    %Save coross section

    cross_section = sqeeze(rec(:,:,200));

    video_generator(cross_section, params)

    %calcualte 2mtf

    mtfResult = calculate2DMTF(cross_section, params);

    % Compute centered magnitude spectrum and normalize its DC component
    mtf2d = abs(fftshift(fft2(slice)));
    center = floor((size(mtf2d) + 1) / 2);
    mtf2d = mtf2d / mtf2d(center(1), center(2));

    %Save 2d mtf

    video_generator(mtf2d, params)

    %calculate 1d mtf

    % Build pixel radii from the image center for radial binning
    [x, y] = meshgrid(1:size(slice, 2), 1:size(slice, 1));
    radius = hypot(x - center(2), y - center(1));
    radial_bin = floor(radius) + 1;

    % Average spectrum values within each radius and create frequency indices
    mtf_curve = accumarray(radial_bin(:), mtf2d(:), [], @mean);
    frequency = linspace(0,1,numel(mtf_curve)); %cycles/ pixel
    frequency = frequency/params.voxel_size; %cycles/mm

    %ploting

    plot(frequency, mtf_curve, 'LineWidth', 1.5);
    mtf = [mtf; mtf_curve(:).'];
    freq = [freq; frequency(:).'];
end

fprintf("done")