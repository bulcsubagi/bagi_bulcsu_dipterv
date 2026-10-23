function output = kmeans_segment_volume(input, params)
k = floor(params.k);
lambda = params.lambda;
debug = params.debug;

if k<2
    error("K must be an integer larger than 1")
end


mask = input~=0;

%% Extract masked intensities and normalize to [0,1]
v = input(mask);

vMin = min(v);
vMax = max(v);

if vMax > vMin
    v = (v - vMin) / (vMax - vMin);
else
    v = zeros(size(v));
end

%% Generate normalized spatial coordinates
sz = size(input);
scale = max(sz) - 1;

[x, y, z] = ndgrid(0:sz(1)-1, 0:sz(2)-1, 0:sz(3)-1);

if scale > 0
    x = x / scale;
    y = y / scale;
    z = z / scale;
end

coords = [x(mask), y(mask), z(mask)];

%% Construct weighted feature matrix
% Each row corresponds to one voxel inside the mask.
% Features: [x, y, z, weighted intensity]

X = [coords, lambda * v];


idx = kmeans(X, k, "MaxIter", 300, 'Options',statset('UseParallel',1));

output = zeros(size(input));

if params.postproc
    tmp_vol =  zeros(size(input));
    tmp_vol(mask) = idx;
    for i = 1:k
        clusterMask = tmp_vol == i;
        clusterMask = bwmorph3( clusterMask, "clean");
        clusterMask = bwmorph3(clusterMask, "fill");
        clusterMask = bwmorph3(clusterMask, "majority");
        output(clusterMask) = i;
    end
else
    output(mask) = idx;
end

end