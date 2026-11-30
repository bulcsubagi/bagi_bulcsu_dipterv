function output = image_noise_correction(input, params)

mask_path = params.mask_path;

load(mask_path, "correction_mask" );

output = input .* reshape(correction_mask, [1, size(correction_mask)]);

end
