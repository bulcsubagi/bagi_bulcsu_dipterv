function output = segment_size_filter(input, params) % Define a function that filters small segments.
%SEGMENT_SIZE_FILTER Removes segments smaller than the volume limit. % Describe the function.
%   INPUT is a 3-D segmented array with background labeled as 0. % Describe the input.
%   PARAMS.LIMIT is the minimum physical segment volume. % Describe the volume limit.
%   PARAMS.VOXEL_SIZE is the isotropic voxel edge length. % Describe the voxel size.

voxel_volume = params.voxel_size^3;
voxel_limit = ceil(params.limit / voxel_volume);

% Count voxels belonging to each label.
counts = accumarray(double(input(input > 0)), 1);

% Identify segments smaller than the threshold.
small_labels = find(counts < voxel_limit);
small_labels(small_labels == 0) = [];

% Remove small segments.
output = input;
output(ismember(input, small_labels)) = 0;

positive = output > 0;
[~, ~, remapped] = unique(output(positive));
sizes = accumarray(remapped, 1);
[~, order] = sort(sizes, 'descend');

ranks = zeros(size(order));
ranks(order) = (1:numel(order))';
output(positive) = ranks(remapped);

end