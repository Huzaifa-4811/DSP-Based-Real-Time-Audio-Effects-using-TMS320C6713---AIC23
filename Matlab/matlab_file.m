clc;
clear;
close all;

[x, Fs] = audioread('original_voice.wav');
x = x(:,1);
x = x / max(abs(x));

N = length(x);
n = (1:N)';

%% ====================================================
%% 1) LOW PITCH (DEEP VOICE)  
%% ====================================================
low_pitch = zeros(2*N,1);
idx = 1;

for k = 1:N
    low_pitch(idx)   = x(k);
    low_pitch(idx+1) = x(k);
    idx = idx + 2;
end

%% ====================================================
%% 2) HIGH PITCH (CHIPMUNK)  
%% ====================================================
high_pitch = x(1:2:end);

%% ====================================================
%% 3) ECHO EFFECT
%% ====================================================
ECHO_DELAY = 8000;
WET_GAIN   = 0.4;
FEEDBACK   = 0.5;

buffer = zeros(ECHO_DELAY,1);
echo = zeros(N,1);
buf_idx = 1;

for k = 1:N
    delayed = buffer(buf_idx);
    echo(k) = x(k) + WET_GAIN * delayed;
    buffer(buf_idx) = x(k) + FEEDBACK * delayed;

    buf_idx = buf_idx + 1;
    if buf_idx > ECHO_DELAY
        buf_idx = 1;
    end
end

echo = echo / max(abs(echo));

%% ====================================================
%% 4) ROBOTIC VOICE
%% ====================================================
env = lowpass(abs(x), 400, Fs);
t = (0:N-1)'/Fs;
carrier = sin(2*pi*120*t);
robotic = env .* carrier;
robotic = robotic / max(abs(robotic));

%% -------- PLAY RESULTS --------
disp('Original');
sound(x, Fs); pause(N/Fs + 1);

disp('Low Pitch (Deep)');
sound(low_pitch, Fs); pause(length(low_pitch)/Fs + 1);

disp('High Pitch (Chipmunk)');
sound(high_pitch, Fs); pause(length(high_pitch)/Fs + 1);

disp('Echo');
sound(echo, Fs); pause(N/Fs + 1);

disp('Robotic');
sound(robotic, Fs);
