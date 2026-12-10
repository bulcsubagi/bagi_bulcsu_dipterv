clear;
clc;
close all

iter_values= [1];

% data_path = 'D:\rontgen\lowres\low_psf_lowres\LEGO_0812.low_psf_lowres.';
data_path = 'D:\rontgen\highres\mid_spf_hr\high_res.mid_spf_hr.';
num_of_recordings = 300;

load("configs\params.mat")

params.number_of_recordings = num_of_recordings;

[data, ~] = loadData(data_path,num_of_recordings);

fprintf("loading done")

params.debug= false;

params.mask_path="configs\flat_corr_mask.mat";

data = image_noise_correction(data, params);

params.reference_data_folder='D:\rontgen\highres\highres_mid_corr_2\high_res.highres_mid_corr_2.' ;
params.bin_threshold = 4000;
params.hor_half_size = 700;
params.ver_half_size = 300;
params.frame_mutiplyer = 2.5;

data = axis_corr(data, params);

data = beam_hardening_corr(data, params);

params.debug = false;

fprintf("corr done")

mtf = [];
freq = [];
times = [];

figure()
hold on
ylim([0,1.1])

ylabel("MTF [-]")
xlabel("Térfrekvencia [1/mm]")

params.recon_angle_offset= 0;
params.recon_center_offset= 0;
params.pixel_size_at_detector= 0.0742;
params.pixel_size_at_target= 0.0406185567;
params.detector_target_distance= 253.779;
% params.voxel_size=0.1;
params.voxel_coutnt= [400,400,800];

params.save_path = "output_data\\offset";
params.slicedim =1;

for i = iter_values

    fprintf(string(i))

    params.algo = "FDK_CUDA";
    params.voxel_size= 0.1;
    params.debug = true;

    tic

    rec = recon3d(data, params);

    tmp = toc;

    times = [times, tmp];

    volumeViewer(rec)

    fprintf("done recon")

    %Save coross section

    cross_section = squeeze(rec(:,:,300));

    cross_section = cross_section/mean(cross_section,"all");

    params.save_path = "output_data\\offset\\cross_section";

    video_generator(reshape(cross_section,[1,400,400]), params);

    %calcualte 2mtf

    % Compute centered magnitude spectrum and normalize its DC component
    mtf2d = abs(fftshift(fft2(cross_section)));
    center = floor((size(mtf2d) + 1) / 2);
    mtf2d = mtf2d / mtf2d(center(1), center(2));

    %Save 2d mtf

    params.save_path = "output_data\\offset\\mtf2d";

    video_generator(reshape(mtf2d,[1,400,400]), params);

    %calculate 1d mtf

    % Build pixel radii from the image center for radial binning
    [x, y] = meshgrid(1:size(cross_section, 2), 1:size(cross_section, 1));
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

legend("Iterácós szám: " + string(iter_values))

save("output_data\offset\center.mat", "freq", "mtf", "iter_values", "times");
fprintf("done")
