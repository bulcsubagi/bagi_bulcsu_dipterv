function [data, out_params] = loadData(folder_path, number_of_recodings)

end_of_path = folder_path(end-3:end);

data = zeros(number_of_recodings, 864, 1536);

if end_of_path == ".mat"
    load(string(folder_path), 'input')
    load(string(folder_path), 'params')
    out_params = params;
    data = input;
else
    for n = 1:number_of_recodings
    filename = folder_path +string(n)+".png";
    data(n,:,:) = imread(filename); 
    end
    out_params = [];
end

end