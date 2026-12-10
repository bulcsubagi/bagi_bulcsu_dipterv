function output = remove_voids(input , params)

limit = params.limit;

output = zeros(size(input));

for i = 1
    working_data = input == i;

    working_data = ~working_data;

    inputparams = params;
    inputparams.debug  = false;
    inputparams.limit = limit;
    inputparams.connectedness= 26;

    working_data = geometric_segment_voulme(working_data, inputparams );
    working_data = ~segment_size_filter(working_data,inputparams);

    output(working_data==1)=i;
end