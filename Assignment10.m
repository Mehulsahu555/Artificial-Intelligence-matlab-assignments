clc; clear;

% XOR input and target
x = [0 0; 0 1; 1 0; 1 1];
T = [0; 1; 1; 0];

% Initialize weights and biases
W1 = rand(2,2);		%input -> hidden
b1 = rand(1,2);

W2 = rand(2,1);		%hidden -> Output
b2 = rand(1,1);

lr = 0.5;
epochs = 5000;
Sigmoid = @(x) 1./(1+exp(-x));

for e = 1:epochs
    %forword Propogation
    hidden_in = x * W1 + b1;
    hidden_out = Sigmoid(hidden_in);

    output_in = hidden_out*W2+b2;
    output = Sigmoid(output_in);

    %Back Propogation
    error = T-output;
    d_output = error .* output .*(1-output);
    d_hidden = (d_output*W2').*hidden_out .*(1-hidden_out);
    % update Weights
    W2 = W2 + lr * hidden_out' * d_output;
    b2 = b2 + lr * sum(d_output);
    W1 = W1 + lr * x' * d_hidden;
    b1 = b1 + lr * sum(d_hidden);
end

% Display Results

disp("XOR Neural Network Output");
disp("Input1 Input2 Output");

for i = 1:4
    fprintf("%d     %d      %.3f\n", x(i,1), x(i,2), output(i));
end