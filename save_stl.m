function output = save_stl(input , params)
debug = params.debug;
save_path = params.save_path;

voxel_size = params.voxel_size;

for i = params.parts(:).'
    working_data = input == i;

    %%void filtering poc

    working_data = ~working_data;

    video_params = params;
    video_params.save_path = "output_data\\";
    video_params.slicedim = 1;
    video_params.debug = false;

    video_generator(working_data, video_params);

    inputparams = params;
    inputparams.debug  = debug;
    inputparams.limit = 1;
    inputparams.connectedness= 26;

    working_data = geometric_segment_voulme(working_data, inputparams );
    working_data = ~segment_size_filter(working_data,inputparams);


    video_generator(working_data, video_params);

    %%


    filename = save_path + "\part_"+ i +"_"+string(datetime('now', 'Format','yyyy_MM_dd_HH_mm')) + ".stl";

    [faces, vertices] = isosurface( working_data, 0.5);

    vertices = (vertices) * voxel_size;
    
    stlwrite(triangulation(faces, vertices), filename);

    if debug
        fprintf('Saved part %d to %s\n', i, filename);
    end

end

output = input;
end