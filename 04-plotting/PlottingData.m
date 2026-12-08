clc, clearvars, close all;

% Lets plot Dummy Data.csv

% baca datanya
data = readtable('Dummy Data.csv');

% Filter datanya ke hanya satu kota
data = data(strcmp(data.City, 'Chennai'), :);

% coba cek beberapa data pertamanya
head(data);

% plot salah satu figure
figure('Name', 'Plotting Real Life Data');
plot(data.Date, data.CO);
xlabel('Date');
ylabel('CO Percentage (%)');
title('Kadar CO di Bengaluru');
grid on;