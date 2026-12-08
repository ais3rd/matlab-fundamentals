%% Section 1: Law of Large Numbers
clc; clearvars; close all;
%{
    Array Hands On Q1.
    Prove that an array of uniformly distributed random numbers rand() will 
    have its mean approach 0 as the length n goes to infinity.
%}

% using rand()
fprintf("\n\tRand()\n")
for i = 1:6
    fprintf("\t%d:\t%.3f\n", i, mean(rand(10^i, 1)));
end

% using coin-fip
score = 0;
fprintf("\n\tCoin Flip\n")
for i = i:100000
    score = score + randi([0, 1]);

    if mod(i,10000) == 0
       fprintf("\t%d:\t%.3f\n", i, score/i);
    end
end
%% Section 2: Student Grade Calculator
clc; clearvars; close all;
%{
    Array Hands On Q2.
    A student has a scoresheet for a course (matakuliah). 
    Each row is [score weight].
    Example:
        [80 0.3;   % 80 with weight 0.3
         70 0.2;   % 70 with weight 0.2
         90 0.5]   % 90 with weight 0.5

    Make a program to calculate the final weighted score and 
    also determine the student’s grade (A, B, C, D, or E) 
    based on the final score.

    A >= 90
    B >= 80
    C >= 70
    D >= 60
    E < 60
%}

% Program template untuk generate scores. Jangan diubah :)
jumlahNilai = 10;
nilai  = randi([30,100], jumlahNilai, 1);
rawW   = rand(jumlahNilai, 1);
bobot  = rawW / sum(rawW);
scores = [nilai bobot];

disp('Student Scoresheet [Score, Weight]:');
disp(scores);

weightedScores = scores(:,1) .* scores(:,2);
finalScore = sum(weightedScores);

if finalScore >= 90
    grade = 'A';
elseif finalScore >= 80
    grade = 'B';
elseif finalScore >= 70
    grade = 'C';
elseif finalScore >= 60
    grade = 'D';
else
    grade = 'E';
end

fprintf('Final Weighted Score: %.2f\n', finalScore);
fprintf('Student Grade: %s\n\n', grade);


%% Section 3: Minesweeper Number Grid
clc; clearvars; close all;
%{
    Programming MATLAB Hands On Q3.
    Lets make a Minesweeper in MATLAB :)
    
    Create a 16x16 matrix representing a Minesweeper board. Set 0 to be an 
    empty field, -1 to be a mine. Make a function that takes that 16x16
    matrix and find the nearby mine for each grid.
%}
fprintf('--- Section 3: Minesweeper Number Grid ---\n');

% Kode untuk generate grid
gridSize = 16;
mineCount = 10;

grid = zeros(gridSize, gridSize);
idx = randperm(gridSize^2, mineCount);
grid(idx) = -1;

disp('Original Minesweeper Grid (-1 = Mine):');
disp(grid);

numberedGrid = calculateMineCounts(grid);

disp('Numbered Minesweeper Grid:');
disp(numberedGrid);

function outputGrid = calculateMineCounts(inputGrid)
    [rows, cols] = size(inputGrid);
    outputGrid = inputGrid;

    for r = 1:rows
        for c = 1:cols
            if inputGrid(r, c) == -1
                continue;
            end

            adjacentMines = 0;
            
            for nr = (r-1):(r+1)
                for nc = (c-1):(c+1)
                    if nr >= 1 && nr <= rows && nc >= 1 && nc <= cols
                        if inputGrid(nr, nc) == -1
                            adjacentMines = adjacentMines + 1;
                        end
                    end
                end
            end
            
            outputGrid(r, c) = adjacentMines;
        end
    end
end

