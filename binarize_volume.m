function output = binarize_volume(input, params)
debug = params.debug;
methode = params.methode;
majotity_filter = params.majority_filter;
true_bin = params.true_bin;

switch methode
    case "threshold"
        threshold = params.threshold;
        vol_bin = input > threshold;
        if debug
            fprintf("Applied threshold binarization.\n");
        end
    case "otsu"
        [n, ~] = histcounts(input);

        otsu_data = otsuthresh(n);

        vol_bin = input>otsu_data;
        if debug
            fprintf("Applied Otsu binarization. Threshold Choosen at %f .\n", otsu_data);
        end

    case "relative_threshold"
        threshold = params.threshold;
        inmin = min(input,[], "all");
        inmax = max(input, [], "all");
        threshold = inmin + threshold * (inmax - inmin);
        vol_bin = input > threshold;

        if debug
            fprintf("Applied relative threshold binarization.\n");
        end
    otherwise
        error("No such methode as: " + methode)
end

vol_bin = bwmorph3(vol_bin, "clean");
vol_bin = bwmorph3(vol_bin, "fill");

if majotity_filter
    vol_bin = bwmorph3(vol_bin, "majority");
end


if true_bin
    output = double(vol_bin);
else
    output = input.*vol_bin;
end
end

