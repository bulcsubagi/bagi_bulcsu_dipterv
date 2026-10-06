function output = video_generator(input, params)
save_path = params.save_path;
filetype = params.filetype;
slicedim = params.slicedim;
debug = params.debug;


if ~exist(save_path, 'dir')
    mkdir(save_path);
end

filename = "video_"+ string(datetime('now', 'Format','yyyy_MM_dd_HH_mm')) + ".";

working_data = input/max(input(:));

v = VideoWriter(save_path + filename + filetype);
open(v)

for n = 1:size(working_data, slicedim)
    idx = repmat({':'}, 1, ndims(working_data));
    idx{slicedim} = n;
    img = squeeze(working_data(idx{:}));
    writeVideo(v, img);
end

close(v)

if debug
    fprintf('Video saved to: %s\n', (save_path + filename + filetype));
end

output = input;

end