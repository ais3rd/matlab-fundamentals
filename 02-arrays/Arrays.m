%% Vektor & Matriks

% Vektor baris & kolom
v = [1 2 3 4 5];       % baris
v = [1, 2, 3, 4, 5];
v = [1 2, 3, 4 5];
v = 1:5;

u = [1; 2; 3; 4; 5];   % kolom

% Rentang & langkah
r1 = 1:5;              % 1 2 3 4 5
r2 = 0:0.5:2;          % 0, 0.5, 1.0, 1.5, 2.0

% Matriks
A = [1 2; 3 4];        % 2x2
B = [5 6; 7 8];        % 2x2

% Ukuran & properti
uk_A = size(A);        % [baris, kolom]
pj_v = length(v);

%% Indexing

e11   = A(1,1);    % baris 1 kolom 1
kol1  = A(:,1);    % seluruh baris, kolom 1
bar2  = A(2,:);    % baris 2, seluruh kolom
sub   = A(1:2, 1); % sub-matriks

% Indeks linear (kolom-major)
lin3  = A(3);      % elemen ke-3 secara linear

%% Operasi Matriks vs Elemen

% Matriks:
M_kali = A * B;    % perkalian matriks
A_tr   = A.';      % transpose
% invA = inv(A);   % invers (jika nonsingular)
detA   = det(A);   % determinan

% Elemen-per-elemen:
E_kali = A .* B;   % .* untuk kali elemen
E_bagi = A ./ B;   % ./ untuk bagi elemen
E_pang = A .^ 2;   % .^ untuk pangkat elemen

%% Logika & Pengindeksan Logis

C = [0.2 0.7; 1.5 0.4];
mask = C > 0.5;    % matriks logika true/false
C(mask) = 0;       % ganti elemen > 0.5 menjadi 0

% Seleksi dengan kondisi pada vektor
x = -3:3;
x_pos = x(x >= 0); % hanya elemen non-negatif

%% Pembuatan Array Cepat

Z = zeros(3,4);    % matriks nol 3x4
O = ones(2,2);     % matriks satuan 2x2
R = rand(3,3);     % 0–1 acak uniform
I = eye(4);        % matriks identitas 4x4

%% Fungsi-Fungsi Umum
d = [5 2 9 1 7];

total = sum(d);
rata  = mean(d);
maks  = max(d);
mins  = min(d);
[d_sorted, idx] = sort(d);
unik = unique([1 1 2 3 3 4]);