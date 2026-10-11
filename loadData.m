function data = loadData(folder_path, number_of_recodings)

end_of_path = folder_path(end-3:end);

if end_of_path == ".mat"
    load(string(folder_path), 'input')
    data = input;
else
    for n = 1:number_of_recodings
    filename = folder_path +string(n)+".png";
    data(n,:,:) = imread(filename); 
    end
end

end