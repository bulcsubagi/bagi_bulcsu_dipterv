%% main.m
% Bulcsú Bagi masters thesis
%
% Required dependencies:
%   Astra toolbox (3rd party toolbox)
%   Statistics and machine learning toolbox
%   Paralell computing toolbox
%   Image processing toolbox
%   
% Each pipeline stage must have the interface:
%   state = stageFunction(state, params)

clear;
clc;
close all

%% Config Path
% configFile = "configs\vec3d_recon_config.json";
% configFile = "configs\postproc_config.json";
configFile = "configs\preproc_test_config.json";

%% Load configuration
cfg = jsondecode(fileread(configFile));

steps    = cfg.pipeline.steps;

fprintf('Starting pipeline: %s\n', cfg.pipeline.name);
fprintf('Number of configured steps: %d\n\n', numel(steps));

%% Execute pipeline

fprintf('[%02d] STARTING   %-20s \n', 0, "Data loading");
tStart = tic;
[data, global_params] = loadData(cfg.pipeline.global.input_folder, cfg.pipeline.global.number_of_recordings);
fprintf('[%02d] FINISHED %-20s in %.3f seconds\n',0,"Data loading", toc(tStart));


if ~isempty(global_params)
    cfg.pipeline.global=global_params;
end

for k = 1:numel(cfg.pipeline.steps)

    step = cfg.pipeline.steps(k);

    if ~step.enabled
            fprintf('[%02d] SKIP  %-20s (disabled)\n', ...
            k, step.name);
        continue;
    end

    fprintf('[%02d] STARTING   %-20s \n', k, step.name);
    tStart = tic;

    % Convert function name from YAML into a function handle
    fn = str2func(step.function);

    params = cfg.pipeline.global;
    overrideFields = fieldnames(step.params);

    for i = 1:numel(overrideFields)
        field = overrideFields{i};
        params.(field) = step.params.(field);
    end

    data = fn(data, params);

    fprintf('[%02d] FINISHED %-20s in %.3f seconds\n',k,step.name, toc(tStart));
end

fprintf('\nPipeline finished.\n');