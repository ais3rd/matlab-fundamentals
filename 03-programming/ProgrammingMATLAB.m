%% For-Loop

% Template
for i = 1:n
    % do something
end

% Contoh
for i = 1:5
    fprintf('Iteration %d\n', i);
end


%% While-Loop

% Template
while condition
    % do something
end

% Contoh
x = 1;
while x <= 5
    fprintf('x is %d\n', x);
    x = x + 1;
end

%% Nested Ifs

% Template
if condition1
    if condition2
        % do something if both are true
    else
        % do something if only condition1 is true
    end
else
    % do something if condition1 is false
end

% Contoh
a = 7;
if a > 0
    if mod(a,2) == 0
        disp("Positive and even");
    else
        disp("Positive and odd");
    end
else
    disp("Not positive");
end

%% Switch

% Template
switch variable
    case value1
        % do something
    case value2
        % do something
    otherwise
        % do something else
end

% Contoh
day = 3;
switch day
    case 1
        disp("Monday");
    case 2
        disp("Tuesday");
    case 3
        disp("Wednesday");
    otherwise
        disp("Another day");
end

%% Function

% Template
function return_variable = function_name(parameters)
    return_variable = 0;
end
% Contoh
function result = addNumbers(a, b)
    result = a + b;
end

%% Contoh Function Lanjut

% Buka file 'myIsPrime.m'