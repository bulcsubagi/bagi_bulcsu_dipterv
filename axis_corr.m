function output = axis_corr(input, params)

ref_folder = params.reference_data_folder;
bin_threshold = params.bin_threshold;
hor_half_size =params.hor_half_size;
ver_half_size =params.ver_half_size;
frame_mutiplyer =params.frame_mutiplyer;
debug = params.debug;

measure_num = params.number_of_recordings;

[reference_data, ~ ] = loadData(ref_folder, measure_num );

reference_data_size = size(reference_data);

image_bin  = (reference_data<bin_threshold);

fill_val = mean(input(:,1:200,1:200), 'all');

output = zeros(measure_num, ver_half_size*frame_mutiplyer, hor_half_size*frame_mutiplyer);
size_rot_img = size(output);

for n = 1:measure_num    
    tmp = regionprops(squeeze(image_bin(n,:,:)), 'Centroid', 'Orientation', 'Area');

    if isscalar(tmp)
        bboxes(n) = tmp;
    else
        % Select the largest detected region when multiple objects are present.
        [~, largestIdx] = max([tmp.Area]);
        bboxes(n) = tmp(largestIdx);
    end 
    
    
    cent = bboxes(n).Centroid;
    ori = bboxes(n).Orientation;
    
    % figure(1)
    % hold on
    % imshow(squeeze(reference_data(n,:,:)),[])
    % ori_rad = deg2rad(ori);
    % horizontal_line = [cent(1)-300, cent(1)+300; cent(2)+tan(ori_rad)*300, cent(2)-tan(ori_rad)*300];
    % vertical_line = [cent(2)-100, cent(2)+100; cent(1)-tan(ori_rad)*100, cent(1)+tan(ori_rad)*100];
    % plot([horizontal_line(1,:)],[horizontal_line(2,:)],'g-', LineWidth=2)
    % plot([vertical_line(2,:)],[vertical_line(1,:)],'m-',LineWidth=2)
    % plot(bboxes(n).Centroid(1), bboxes(n).Centroid(2),'r*')
    % pause(0.1)
    
    % img_tmp =
    % input(n,ceil(cent(2)-ver_half_size:cent(2)+ver_half_size),ceil(cent(1)-hor_half_size:cent(1)+hor_half_size)); % backup 
    img_tmp = input(n,ceil(cent(2)-ver_half_size:cent(2)+ver_half_size),ceil(reference_data_size(3)/2-hor_half_size:reference_data_size(3)/2+hor_half_size));
    img_tmp2 = imrotate(reshape(img_tmp,[ver_half_size*2+1,hor_half_size*2+1]),-ori,'loose');%sqeeze el is meg lehetne oldani?
    size_tmp = size(img_tmp2);

    center_offset = floor([(size_rot_img(2)-size_tmp(1))/2, (size_rot_img(3)-size_tmp(2))/2]);

    output(n,center_offset(1):center_offset(1)+size_tmp(1)-1,center_offset(2):center_offset(2)+size_tmp(2)-1) = reshape(img_tmp2,[1,size_tmp(1),size_tmp(2)]);

    img_mask = (output(n,:,:))==0;
    output(n,:,:) = output(n,:,:) + img_mask*fill_val;

end

if debug
    for j= 1:1
        for n = 1:measure_num
            imshow(squeeze(output(n,:,:)),[])
        end
    end
end

end