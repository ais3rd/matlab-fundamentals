%% Sintaks Dasar
% File contoh ringkas untuk seminar
% Jalankan setiap section (%%) secara terpisah.

%% Variabel & Operasi Dasar
a = 3;                  % angka (double)
b = 4;
c = a^2 + b^2;          % pangkat dengan ^
nama = 'MATLAB';        % char (single quotes)
nama_sama = "MATLAB";   % string (double quotes)
benar = true;           % logika

% Operator umum
penjumlahan     = a + b;
pengurangan     = a - b;
perkalian       = a * b;
pembagian       = a / b;
pangkat         = a ^ 2;

% Tampilkan hasil (tanpa ; agar tampil), bisa terkena warning...
penjumlahan, pengurangan, perkalian, pembagian, pangkat

% ...atau menggunakan disp()
disp(penjumlahan)
disp(pengurangan)
disp(perkalian)
disp(pembagian)
disp(pangkat)

% ... atau menggunakan printf()
fprintf("%ld %ld %ld %ld %ld\n", penjumlahan, pengurangan, perkalian, pembagian, pangkat)

%% Dasar-Dasar Sintaks

% Komentar satu baris: diawali %
% Komentar blok:
%{
   Ini komentar multi-baris
%}
