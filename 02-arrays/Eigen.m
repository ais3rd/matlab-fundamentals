% Define the matrix
A = [-5 2; 2 -2];

% Calculate eigenvalues
lambdas = eig(A);
lambda_1 = lambdas(1);
lambda_2 = lambdas(2);

% Find raw, integer eigenvectors using the 'rational' null space basis
v1_raw = null(A - lambda_1*eye(2), 'r');
v2_raw = null(A - lambda_2*eye(2), 'r');

% Display the un-normalized results
fprintf('Lambda 1 = %.4f\nRaw Eigenvector 1:\n', lambda_1);
disp(v1_raw);

fprintf('Lambda 2 = %.4f\nRaw Eigenvector 2:\n', lambda_2);
disp(v2_raw);
