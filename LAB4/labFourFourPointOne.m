clear;
%% Signal 1
load('lab04_analysis_signal1.mat'); % loads t and x
% (a) Time domain (first 100 samples)
figure;
plot(t(1:100), x(1:100));
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Signal 1 - Time Domain (first 100 samples)');

% (b) PSD with first 100 samples
N = length(x(1:100));
xdft = fft(x(1:100));
xdft = xdft(1:N/2+1);
psdx = (1/(Fs*N))*abs(xdft).^2;
psdx(2:end-1) = 2*psdx(2:end-1);
freq = 0:Fs/length(x(1:100)):Fs/2;

figure;
plot(freq,10*log10(psdx))
grid on
title('Frequency Domain, first 100 data points used')
xlabel('Frequency (Hz)')
ylabel('Power/Frequency dB(Vrms^2/Hz)')

% (c) PSD with full data
N = length(x);
xdft = fft(x);
xdft = xdft(1:N/2+1);
psdx = (1/(Fs*N))*abs(xdft).^2;
psdx(2:end-1) = 2*psdx(2:end-1);
freq = 0:Fs/length(x):Fs/2;

figure;
plot(freq, 10*log10(psdx))
grid on
title('Frequency Domain ')
xlabel('Frequency (Hz)')
ylabel('Power/Frequency dB(Vrms^2/Hz)')

%% d) Signal 2
load('lab04_analysis_signal2.mat'); % loads t and x

% Time domain (first 100 samples)
figure;
plot(t, x);
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Signal 2 - Time Domain');

% PSD with first 100 samples
N = length(x(1:100));
xdft = fft(x(1:100));
xdft = xdft(1:N/2+1);
psdx = (1/(Fs*N))*abs(xdft).^2;
psdx(2:end-1) = 2*psdx(2:end-1);
freq = 0:Fs/length(x(1:100)):Fs/2;

figure;
plot(freq,10*log10(psdx))
grid on
title('Signal 2 - Frequency Domain, first 100 data points used')
xlabel('Frequency (Hz)')
ylabel('Power/Frequency dB(Vrms^2/Hz)')

% PSD with full data
N = length(x);
xdft = fft(x);
xdft = xdft(1:N/2+1);
psdx = (1/(Fs*N))*abs(xdft).^2;
psdx(2:end-1) = 2*psdx(2:end-1);
freq = 0:Fs/length(x):Fs/2;

figure;
plot(freq, 10*log10(psdx))
grid on
title('Signal 2 - Frequency Domain ')
xlabel('Frequency (Hz)')
ylabel('Power/Frequency dB(Vrms^2/Hz)')

%% Signal 3
load('lab04_analysis_signal3.mat');

% Time domain (first 100 samples)
figure;
plot(t, x);
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Signal 3 - Time Domain');

% PSD with first 100 samples
N = length(x(1:100));
xdft = fft(x(1:100));
xdft = xdft(1:N/2+1);
psdx = (1/(Fs*N))*abs(xdft).^2;
psdx(2:end-1) = 2*psdx(2:end-1);
freq = 0:Fs/length(x(1:100)):Fs/2;

figure;
plot(freq,10*log10(psdx))
grid on
title('Signal 3 - Frequency Domain, first 100 data points used')
xlabel('Frequency (Hz)')
ylabel('Power/Frequency dB(Vrms^2/Hz)')

% PSD with full data
N = length(x);
xdft = fft(x);
xdft = xdft(1:N/2+1);
psdx = (1/(Fs*N))*abs(xdft).^2;
psdx(2:end-1) = 2*psdx(2:end-1);
freq = 0:Fs/length(x):Fs/2;

figure;
plot(freq, 10*log10(psdx))
grid on
title('Signal 3 - Frequency Domain ')
xlabel('Frequency (Hz)')
ylabel('Power/Frequency dB(Vrms^2/Hz)')
