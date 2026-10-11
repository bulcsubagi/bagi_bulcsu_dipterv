function output = volume_view(input, params)
type = params.type();
if (type == "volumeView")
    volumeViewer(input)
elseif (type == "volumeSegmenter")
    volumeSegmenter(input)
else 
    error(("No type option as: "+type))
end 
output =  input;
end