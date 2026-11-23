function output = image_noise_correction(input, params)


% referce_path = "D:\rontgen20260422\dc_motor\LEGO_0812.dc_motor.1.png";
% raw_path = "D:\rontgen20261120\images\dc_highres\high_res.dc_highres.1.png";
%
% step_size= 256;
% offset = 129;

step_size= params.step_size;
offset = params.offset;

image_cols = (offset:step_size:1536);
tmp = image_cols+1;
image_cols = [image_cols, tmp];

% ref_img = imread(referce_path);
% figure(Name="ref")
% imshow(ref_img, [])
% colormap jet

% raw_img = imread(raw_path);
% figure(Name="raw")
% imshow(raw_img, [])
% colormap jet

% figure(Name= 'wip')
% wip_img = raw_img;

wip_img = input;

stripes =  wip_img(:,:, image_cols);
offstripes1 = wip_img(:,:, image_cols+2);
offstripes2 = wip_img(:,:, image_cols-2);

correction_factor =  (mean(offstripes2,"all")+mean(offstripes1,"all"))/(mean(stripes,"all")*2);

wip_img(:,:, image_cols) = stripes * correction_factor;

output = wip_img;

% imshow(wip_img, [])
% colormap jet
% hold on
% plot(image_cols,500, 'xr')

end
