function output = recon2d(input, params)

recon_size = params.voxel_coutnt;
voxel_size = params.voxel_size;
recon_size(1) = [];

number_of_recordings = params.number_of_recordings;
offset = params.recon_angle_offset;

detector_to_target = params.detector_target_distance;
detector_pixel_size = params.pixel_size_at_detector;
target_pixel_size =  params.pixel_size_at_target;
source_to_target = calcSource2Target(detector_to_target, detector_pixel_size, target_pixel_size);

debug = params.debug;

step = 360/number_of_recordings; %deg
angles = deg2rad((0:step:(360-step))-offset); %rad

angles = angles - (angles>(2*pi))*(2*pi); %convering back to [0 2pi)

angles = 2*pi -angles;

start_slice = params.start_slice;
end_slice = params.end_slice;
num_of_slice = params.num_of_slice;

slices = ceil(linspace(start_slice, end_slice, num_of_slice));

algo = params.algo;

if(algo == "SIRT" || algo =="SART" || algo == "ART" || algo=="CGLS")
    iter = params.iter;
else
    iter = 1;
end

min_x= recon_size(1)*voxel_size*-0.5;
max_x= -min_x;
min_y= recon_size(2)*voxel_size*-0.5;
max_y= -min_y;

vol_geom = astra_create_vol_geom(recon_size(1), recon_size(2),  min_x, max_x, min_y, max_y); %reconstruction geometry

proj_geom = astra_create_proj_geom('fanflat', detector_pixel_size, size(input,2), angles,source_to_target, detector_to_target );

if debug
    figure()
    astra_geom_visualize(proj_geom,vol_geom)
    axis equal
end

for slice_index = 1:numel(slices)
    slice = slices(slice_index);

    for n = 1:number_of_recordings %itarating over the projections
        one_line = input(n,:,slice); %cutting a single crossection form the images
        sinogram(n,:) = double(one_line); %TODO preallocation
    end

    rec_id = astra_mex_data2d('create', '-vol', vol_geom);

    proj_id = astra_create_projector( 'line_fanflat', proj_geom, vol_geom);

    sinogram_id = astra_mex_data2d('create', '-sino', proj_geom, sinogram);

    % Available algorithms:
    % ART, SART, SIRT, CGLS, FBP
    % Create the algorithm object from the configuration structure

    if debug
        fprintf("Algorithm Used: "+ algo+ " Iteration number: " + iter + "\n")
    end

    switch(algo)
        case "SIRT"
            cfg = astra_struct('SIRT');
            cfg.ProjectionDataId = sinogram_id;
            cfg.ReconstructionDataId = rec_id;
            cfg.ProjectorId = proj_id;

            alg_id = astra_mex_algorithm('create', cfg);

            astra_mex_algorithm('iterate', alg_id,iter);

        case "SART"
            cfg = astra_struct('SART');
            cfg.ProjectionDataId = sinogram_id;
            cfg.ReconstructionDataId = rec_id;
            cfg.ProjectorId = proj_id;

            alg_id = astra_mex_algorithm('create', cfg);

            astra_mex_algorithm('iterate', alg_id,iter);

        case "ART"
            cfg = astra_struct('ART');
            cfg.ProjectionDataId = sinogram_id;
            cfg.ReconstructionDataId = rec_id;
            cfg.ProjectorId = proj_id;

            alg_id = astra_mex_algorithm('create', cfg);

            astra_mex_algorithm('iterate', alg_id,iter);

        case "BP"
            cfg = astra_struct('BP');
            cfg.ProjectionDataId = sinogram_id;
            cfg.ReconstructionDataId = rec_id;
            cfg.ProjectorId = proj_id;

            alg_id = astra_mex_algorithm('create', cfg);

            astra_mex_algorithm('run', alg_id);

        case "CGLS"
            cfg = astra_struct('CGLS');
            cfg.ProjectionDataId = sinogram_id;
            cfg.ReconstructionDataId = rec_id;
            cfg.ProjectorId = proj_id;

            alg_id = astra_mex_algorithm('create', cfg);

            astra_mex_algorithm('iterate', alg_id,iter);

        otherwise
            error(("No such reconstruction algorithim as: "+algo) )

    end

    output(slice_index,:,:) = astra_mex_data2d('get', rec_id);

    astra_mex_projector('delete', proj_id);
    astra_mex_algorithm('delete', alg_id);
    astra_mex_data2d('delete', rec_id);
    astra_mex_data2d('delete', sinogram_id);
end

if debug
    figure()
    imshow(squeeze(output(1,:,:)),[])
    colormap jet
    colorbar
end

end