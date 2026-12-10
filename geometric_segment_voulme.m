function output = geometric_segment_voulme(input, params)
debug = params.debug; 

output = zeros(size(input), 'double');
connectedness = params.connectedness;
segmentValues = unique(input(:));
segmentValues(segmentValues == 0) = [];

if debug
    fprintf(string(max(segmentValues,[],'all')))
end

nextLabel = 1;
for value = segmentValues.'
    components = bwconncomp(input == value, connectedness);
    for k = 1:components.NumObjects
        output(components.PixelIdxList{k}) = nextLabel;
        nextLabel = nextLabel + 1;
    end
end
end