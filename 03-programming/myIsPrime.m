%% Contoh Function Prima

function x = myIsPrime(n)
    if n <= 1 || n ~= floor(n)
        x = false;
        return;
    end
    
    for k = 2:sqrt(n)
        if mod(n, k) == 0
            x = false;
            return;
        end
    end
    
    x = true;
end

% Untuk run function ini, panggil myIsPrime di Command Window.
% Contohnya: myIsPrime(5)