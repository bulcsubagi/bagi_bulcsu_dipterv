function output = segment_volume(input, params)
debug = params.debug;
segmenting = params.segmenting;

[n, edges] = histcounts(input);

otsu_data = otsuthresh(n);

vol_bin = input>otsu_data;

% vol_bin = bwmorph3(vol_bin, "clean");
vol_bin = bwmorph3(vol_bin, "fill");
vol_bin = bwmorph3(vol_bin, "majority");

if segmenting
    [labels, ~, ~] = clusterMaskedVolume(input, vol_bin, 3, 2:10);
end

output = labels;
% output = input.*vol_bin;

end


function [L, k, idx] = clusterMaskedVolume(V, mask, lambda, kRange)
% V       : 3D double-valued volume
% mask    : 3D logical mask
% lambda  : intensity weight (e.g. 3)
% kRange  : candidate cluster counts (e.g. 2:10)
%
% L       : 3D cluster-label volume; outside mask is cluster 1
% k       : selected number of clusters
% idx     : labels for masked voxels, in MATLAB logical-index order

%% Extract masked intensities and normalize to [0,1]
v = V(mask);

vMin = min(v);
vMax = max(v);

if vMax > vMin
    v = (v - vMin) / (vMax - vMin);
else
    v = zeros(size(v));
end

%% Generate normalized spatial coordinates
sz = size(V);
scale = max(sz) - 1;

[x, y, z] = ndgrid(0:sz(1)-1, ...
    0:sz(2)-1, ...
    0:sz(3)-1);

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

%% Clustering algorithm (replace this function to change algorithms)
[idx, k] = clusterFeatures(X, kRange);

%% Reconstruct the original volume
% Outside-mask voxels default to the smallest cluster index: 1.
L = zeros(size(V));
L(mask) = idx;

end


function [idx, k] = clusterFeatures(X, kRange)
% Select k using the Calinski-Harabasz criterion, then run k-means.

n = size(X, 1);
kRange = kRange(kRange >= 2 & kRange < n);

% eva = evalclusters(X, "kmeans", "CalinskiHarabasz", ...
%     "KList", kRange);
% 
% k = eva.OptimalK

k = 2;

idx = kmeans(X, k, "Replicates", 3, "MaxIter", 300);

end
