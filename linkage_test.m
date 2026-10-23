function output = linkage_test(input , params)
lambda = params.lambda;
cutoff = params.cutoff;
debug = params.debug;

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

%% Clustering

Z = linkage(X, "ward","euclidean", savememory='on');

fprintf("here")

clusterLabels = cluster(Z, maxclust=cutoff);


fprintf("here2")

output = zeros(size(input));
output(mask) = clusterLabels;


if debug
    dendrogram(Z,ShowCut=true)
end


end