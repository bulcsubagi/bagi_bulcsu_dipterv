function output = volume_view(input, params)
type = params.type;
voxel_size = params.voxel_size;


if (type == "volumeView")
    volumeViewer(input)

elseif (type == "volumeSegmenter")
    volumeSegmenter(input)

elseif (type == "volshow")
    style= params.style;
    sx = voxel_size;
    A = [sx 0 0 0; 0 sx 0 0; 0 0 sx 0; 0 0 0 1];
    tform = affinetform3d(A);

    perc = prctile(input, [1,99], "all");
    cmap = jet(256);

    if isfield(params, 'parts')
        tmp = zeros(size(input), "like", input);
        for i = params.parts(:).'
            tmp = tmp + input .* (input == i);  %%ez mi;rt mukodik
        end
    else
        tmp = input;
    end 

    viewer = viewer3d();
    volshow(tmp, Parent=viewer, Colormap=cmap, Alphamap="cubic", RenderingStyle=style,Transformation=tform, DisplayRange=[perc(1), perc(2)]);
    viewer.ScaleBar = "on";
    viewer.SpatialUnits= 'mm';
    viewer.RenderingQuality = "high";
    
else 
    error(("No type option as: "+type))
end 
output =  input;
end