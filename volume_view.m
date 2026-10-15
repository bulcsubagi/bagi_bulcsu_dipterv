function output = volume_view(input, params)
type = params.type;
style = params.style;
voxel_size = params.voxel_size;


if (type == "volumeView")
    volumeViewer(input)

elseif (type == "volumeSegmenter")
    volumeSegmenter(input)

elseif (type == "volshow")
    sx = voxel_size;
    A = [sx 0 0 0; 0 sx 0 0; 0 0 sx 0; 0 0 0 1];
    tform = affinetform3d(A);

    perc = prctile(input, [1,99], "all");
    cmap = jet(256);

    viewer = viewer3d();
    volshow(input, Parent=viewer, Colormap=cmap,RenderingStyle=style,Transformation=tform, DisplayRange=[perc(1), perc(2)]);
    viewer.ScaleBar = "on";
    viewer.RenderingQuality = "high";
    
else 
    error(("No type option as: "+type))
end 
output =  input;
end