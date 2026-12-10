function output = recon3d(input, params)

sinogram = permute(input, [2,1,3]);

recon_size = params.voxel_coutnt;
voxel_size = params.voxel_size;

number_of_recordings = params.number_of_recordings;
offset = params.recon_angle_offset;

longiudinal_offset = params.recon_center_offset;

detector_to_target = params.detector_target_distance;
detector_pixel_size = params.pixel_size_at_detector;
target_pixel_size =  params.pixel_size_at_target;
source_to_target = calcSource2Target(detector_to_target, detector_pixel_size, target_pixel_size );

% source_to_target = 560-detector_to_target; % <----------------------------------------DEBUG


debug = params.debug;
algo = params.algo;

step = 360/number_of_recordings; %deg
angles = deg2rad(((360-step):-step:0)-offset); %rad

angles = angles - (angles>(2*pi))*(2*pi); %convering back to [0 2pi)

angles = 2*pi - angles;

if(algo == "SIRT3D_CUDA" || algo =="CGLS3D_CUDA")
    iter = params.iter;
else
    iter = 1;
end

min_x= recon_size(1)*voxel_size*-0.5;
max_x= -min_x;
min_y= recon_size(2)*voxel_size*-0.5;
max_y= -min_y;
min_z= recon_size(3)*voxel_size*-0.5 - longiudinal_offset;
max_z= -min_z - 2 * longiudinal_offset;

vol_geom = astra_create_vol_geom(recon_size(1), recon_size(2), recon_size(3),  min_x, max_x, min_y, max_y, min_z, max_z); %reconstruction geometry

proj_geom = astra_create_proj_geom('cone', detector_pixel_size, detector_pixel_size, size(sinogram,3), size(sinogram,1), angles ,source_to_target, detector_to_target);

rec_id = astra_mex_data3d('create', '-vol', vol_geom);

proj_id = astra_mex_data3d('create', '-proj3d', proj_geom, sinogram);

if debug
    fprintf("Algorithm Used: "+ algo+ " Iteration number: " + iter + "\n")

    % detector_to_target
    % detector_pixel_size
    % target_pixel_size
    % source_to_target
    % 
    % detector_to_target + source_to_target
    
    % figure()
    % astra_geom_visualize(proj_geom,vol_geom)
    % axis equal
end

switch(algo)
    case "FDK_CUDA"
        cfg = astra_struct('FDK_CUDA');
        cfg.ProjectionDataId = proj_id;
        cfg.ReconstructionDataId = rec_id;
        algorithm_id = astra_mex_algorithm('create', cfg);

        astra_mex_algorithm('run', algorithm_id);

        output = astra_mex_data3d('get', rec_id);

    case "BP3D_CUDA"
        cfg = astra_struct('BP3D_CUDA');
        cfg.ProjectionDataId = proj_id;
        cfg.ReconstructionDataId = rec_id;
        algorithm_id = astra_mex_algorithm('create', cfg);

        astra_mex_algorithm('run', algorithm_id);

        output = astra_mex_data3d('get', rec_id);
    case "SIRT3D_CUDA"
        cfg = astra_struct('SIRT3D_CUDA');
        cfg.ProjectionDataId = proj_id;
        cfg.ReconstructionDataId = rec_id;
        algorithm_id = astra_mex_algorithm('create', cfg);

        astra_mex_algorithm('iterate', algorithm_id, iter);
        
        output = astra_mex_data3d('get', rec_id);
    case "CGLS3D_CUDA"
        cfg = astra_struct('CGLS3D_CUDA');
        cfg.ProjectionDataId = proj_id;
        cfg.ReconstructionDataId = rec_id;
        algorithm_id = astra_mex_algorithm('create', cfg);

        astra_mex_algorithm('iterate', algorithm_id, iter);
        
        output = astra_mex_data3d('get', rec_id);
    otherwise
        error(("No such reconstruction algorithim as: "+algo) )
end

astra_clear

end