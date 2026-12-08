clc, clearvars, close all;

%% Simple Plot

% buat vektor untuk x-axis
x = 1:0.01:20;
x = linspace(1, 20, 1901);

% buat fungsi f(x) untuk y-axis
y = sin(x);

% plot grafik x vs. y
plot(x, y);

%% Styling
% Reference: https://www.mathworks.com/help/matlab/ref/plot.html

% plot grafik x vs. y
plot(x, y, ...
    'LineStyle', '--', ...
    'Marker', '.', ...
    'Color', 'red');

% atau bisa seperti ini
plot(x, y, 'r--.');

%% Naming Things and Adding Grids

% Mengganti nama window
figure('Name','sin(x) Plot', ...
    'NumberTitle','off');
plot(x, y);

% menambah grid
grid("on");

% menambah label untuk kedua axis
xlabel('t(rad)');
ylabel('y(t)');

%% Adding more than one line (first way)
y1 = sin(x) + sin(x.^2) - x;
y2 = exp(x/10) + log(sqrt(x));

% Mengganti nama window
figure('Name','sin(x) Plot', ...
    'NumberTitle','off');
plot(x, y1, x, y2)

% menambah grid
grid("on");

% menambah label untuk kedua axis
xlabel('t(rad)');
ylabel('y(t)');

%% Adding more than one line (second way)
y1 = sin(x) + sin(x.^2) - x;
y2 = exp(x/10) + log(sqrt(x));

% Mengganti nama window
figure('Name','sin(x) Plot', ...
    'NumberTitle','off');
plot(x, y1);
hold("on");
plot(x, y2);
hold("off");

% menambah grid
grid("on");

% menambah label untuk kedua axis
xlabel('t(rad)');
ylabel('y(t)');

%% Adding legends (first way)
y1 = sin(x) + sin(x.^2) - x;
y2 = exp(x/10) + log(sqrt(x));

% Mengganti nama window
figure('Name','sin(x) Plot', ...
    'NumberTitle','off');
plot(x, y1, x, y2);

% menambah grid
grid("on");

% menambah label untuk kedua axis
xlabel('t(rad)');
ylabel('y(t)');

% menambah legend
legend('First eq.', 'Second eq.');

%% Adding legends (second way)
y1 = sin(x) + sin(x.^2) - x;
y2 = exp(x/10) + log(sqrt(x));

% Mengganti nama window
figure('Name','sin(x) Plot', ...
    'NumberTitle','off');

% plot sekaligus menambah legend
plot(x, y1, ...
    'DisplayName', 'First eq.');
hold("on");
plot(x, y2, ...
    'DisplayName', 'Second eq.');
hold("off");

legend();

% menambah grid
grid("on");

% menambah label untuk kedua axis
xlabel('t(rad)');
ylabel('y(t)');