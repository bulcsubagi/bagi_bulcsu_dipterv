function output = video_generator(input, params)
save_path = params.save_path;
slicedim = params.slicedim;
debug = params.debug;

if ~exist(save_path, 'dir')
    mkdir(save_path);
end

input = double(input);
input_min = min(input(:));
input_range = max(input(:)) - input_min;
working_data = (input - input_min) / max(input_range, eps);

if size(working_data, 1) == 1
    filename = save_path + "\slice_"+ string(datetime('now', 'Format','yyyy_MM_dd_HH_mm_ss')) + ".png";
    imwrite(squeeze(working_data), filename);
else
    filename = "video_"+ string(datetime('now', 'Format','yyyy_MM_dd_HH_mm_ss')) + ".avi";
    v = VideoWriter(save_path + filename);
    open(v)

    for n = 1:size(working_data, slicedim)
        idx = repmat({':'}, 1, ndims(working_data));
        idx{slicedim} = n;
        img = squeeze(working_data(idx{:}));
        cmap = jet(256);
        img = ind2rgb(round(img * 255) + 1, cmap);
        writeVideo(v, img);
    end

    close(v)

    if debug
        fprintf('Video saved to: %s\n', (save_path + filename + filetype));
    end
end

output = input;

end