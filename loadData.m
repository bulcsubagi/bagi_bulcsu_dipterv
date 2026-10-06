function data = loadData(folder_path, number_of_recodings)

for n = 1:number_of_recodings
    filename = folder_path +string(n)+".png";
    data(n,:,:) = imread(filename); 
end

end