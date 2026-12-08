% 1. Define signal parameters
Fs = 1000;            % Sampling frequency (Hz)
T = 1 / Fs;           % Sampling period
L = 1500;             % Length of signal
t = (0:L-1) * T;      % Time vector

% 2. Create a sample signal (50 Hz and 120 Hz sinusoids plus noise)
S = 0.7*sin(2*pi*50*t) + sin(2*pi*120*t);
X = S + 2*randn(size(t)); % Add random noise

% 3. Compute the Fourier transform
Y = fft(X);

% 4. Compute the two-sided spectrum and single-sided spectrum
P2 = abs(Y/L);
P1 = P2(1:L/2+1);
P1(2:end-1) = 2*P1(2:end-1);

% 5. Define the frequency domain vector
f = Fs*(0:(L/2))/L;

% 6. Plot the single-sided amplitude spectrum
plot(f, P1)
title('Single-Sided Amplitude Spectrum of X(t)')
xlabel('Frequency (Hz)')
ylabel('|P1(f)|')
