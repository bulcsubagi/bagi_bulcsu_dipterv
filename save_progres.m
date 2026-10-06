function output = save_progres(input, params)
save_path = params.save_path;
debug = params.debug;

if ~exist(save_path, 'dir')
    mkdir(save_path);
end

filename = "progress_"+ string(datetime('now', 'Format','yyyy_MM_dd_HH_mm')) + ".mat";

save(fullfile(save_path, filename), 'input', 'params');

if debug
    fprintf("Progress file saved to: %-20s \n", (save_path+filename))
end

output = input;
end