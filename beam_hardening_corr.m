% clear
% 
% 
% imgpath = "measurement_data\gamma\LEGO_0812.gamma_test.1.png";
% 
% bbox(1, :,:) = [122,232;94 ,229];
% bbox(2, :,:) = [372,442;327,551];
% bbox(3, :,:) = [501,569;329,542];
% bbox(4, :,:) = [613,680;321,542];
% bbox(5, :,:) = [715,781;317,540];
% bbox(6, :,:) = [829,883;308,542];
% 
% widths = [0,2, 4, 5.9, 7.8, 9.8];
% 
% % imgpath = "measurement_data\gamma\LEGO_0812.gamma_test.30.png";
% % bbox(1, :,:) = [ 201,987 ;110 ,265 ];
% % bbox(2, :,:) = [ 378,450 ;353 ,587 ];
% % bbox(3, :,:) = [ 491,566 ; 363,587];
% % bbox(4, :,:) = [ 602,677 ;355 ,579 ];
% % bbox(5, :,:) = [ 720,781 ; 345, 570];
% % bbox(6, :,:) = [ 827,895 ; 347, 587 ];
% 
% img = imread(imgpath);
% test = beam_hardening_corr1(img, imgpath, widths, bbox, true);

function data_out = beam_hardening_corr(data_in, params)

ref_image_path = params.ref_image_path;
ref_line_integral = params.ref_line_integral;
ref_bbox = params.ref_bbox;
debug = params.debug;

if size(ref_line_integral,1) ~= size(ref_bbox,1)
    error("Reference value vector and reference bbox matrix should have the same size")
end

img_ref = imread(ref_image_path);

if debug
    imshow(img_ref,[])
    colormap jet
    colorbar
end

avg=zeros(size(ref_line_integral));

for i = 1:size(ref_line_integral,1)
    box = squeeze(ref_bbox(i, :,:));
    avg(i) = mean(img_ref(box(2,1):box(2,2), box(1,1):box(1,2)), "all");
end


I0 = avg(1);
p_raw_steps = -log(avg ./ I0);     % Non-linear attenuation values
bhc_coeffs = polyfit(p_raw_steps, ref_line_integral, 2);

log_corrected_data = -log(double(data_in)./I0);
data_out = polyval(bhc_coeffs, log_corrected_data);
data_out = max(data_out, 0);

if debug % Display the corrected image
    log_corrected_ref_img = -log(double(img_ref)./I0);
    linear_ref_image  =  polyval(bhc_coeffs, log_corrected_ref_img);
    linear_ref_image = max(linear_ref_image, 0);

    imshow(linear_ref_image, []);
    colormap jet;
    colorbar;

    for i = 1:size(ref_line_integral,1)
        box = squeeze(ref_bbox(i, :,:));
        avg_debug(i) = mean(linear_ref_image(box(2,1):box(2,2), box(1,1):box(1,2)),"all");

        fprintf("Corrected value: %.4f    Reference value: %.4f\n", ...
            avg_debug(i), ref_line_integral(i))
    end
end
end