function output = axis_offset_corr(input, params)

ref_folder = params.reference_data_folder;
bin_threshold = params.bin_threshold;
debug = params.debug;

measure_num = params.number_of_recordings;

[reference_data, ~ ] = loadData(ref_folder, measure_num);

reference_data_size = size(reference_data);

image_bin  = (reference_data<bin_threshold);

for n = 1:measure_num    
    tmp = regionprops(squeeze(image_bin(n,:,:)), 'Centroid', 'Area');

    if isscalar(tmp)
        bboxes(n) = tmp;
    else
        % Select the largest detected region when multiple objects are present.
        [~, largestIdx] = max([tmp.Area]);
        bboxes(n) = tmp(largestIdx);
    end     
    cent(n,:) = bboxes(n).Centroid;
end

offset = size(input,2)/2 - mean(cent(:,2));

output = input;
offset = round(offset);

if offset > 0
    output(:, 1:offset,:) = [];
elseif offset < 0
    output(:, end-offset+1:end, :) = [];
end



if debug
    figure;
    h = imshow(squeeze(output(1,:,:)), []);
    axis image off;

    for n = 1:measure_num
        set(h, 'CData', squeeze(output(n,:,:)));
        title(sprintf('Frame %d/%d', n, measure_num));
        drawnow;
    end
end

end