clc, clearvars, close all;

%% Adding more than one plot in a window

%{
    Syntax

    subplot(number_of_row, number_of_column, plot_number);
    plot(...);
%}

%% Example

x = 0:0.01:20;

figure('Name', 'Types of Test Signal', NumberTitle='off');

% Random
y = randn(size(x));
subplot(2, 2, 1);
plot(x, y);
xlabel '';
ylabel '';
ylim([min(y) * 1.2, max(y) * 1.2]);
title 'Random';
grid on;

% Chirp
y = sin(exp(0.2 * x));
subplot(2,2,2);
plot(x, y);
xlabel('Time (s)');
ylabel('Amplitude');
ylim([min(y) * 1.2, max(y) * 1.2]);
title('Chirp');
grid on;

% Multi Sine
y = sin(2*pi*0.1*x) + 0.7*sin(2*pi*0.3*x) + 0.5*sin(2*pi*0.6*x);
subplot(2,2,3);
plot(x, y);
xlabel('Time (s)');
ylabel('Amplitude');
ylim([min(y) * 1.2, max(y) * 1.2]);
title('Multisine');
grid on;

% Square
y = square(2*pi*0.5*x);
subplot(2,2,4);
plot(x, y);
xlabel('Time (s)');
ylabel('Amplitude');
ylim([min(y) * 1.2, max(y) * 1.2]);
title('Square Wave');
grid on;