function output = expand_frame(input, params)
horizontal_margin = params.horizontal_margin;
verical_margin = params.verical_margin;

data_size = size(input);

fill_val = mean(input(:,1:200,1:200), 'all');

output = ones([data_size(1), data_size(2)+2*verical_margin, data_size(3)+2*horizontal_margin])* fill_val;

output(:, verical_margin:data_size(2)+verical_margin-1, horizontal_margin:data_size(3)+horizontal_margin-1)=input;

end