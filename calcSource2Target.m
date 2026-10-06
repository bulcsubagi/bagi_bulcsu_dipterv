function sourceToTarget = calcSource2Target(detector_to_target, pixel_size_detector, pixel_size_target )
    sourceToTarget = detector_to_target/((pixel_size_detector/pixel_size_target)-1);
end