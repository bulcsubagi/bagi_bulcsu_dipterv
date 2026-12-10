function output = save_stl(input , params)
debug = params.debug;
save_path = params.save_path;

voxel_size = params.voxel_size;

for i = params.parts(:).'
    working_data = input == i;

    filename = save_path + "\part_"+ i +"_"+string(datetime('now', 'Format','yyyy_MM_dd_HH_mm')) + ".stl";

    [faces, vertices] = isosurface(  working_data, 0.5);

    vertices = (vertices) * voxel_size;
    
    stlwrite(triangulation(faces, vertices), filename);

    if debug
        fprintf('Saved part %d to %s\n', i, filename);
    end

end

output = input;
end