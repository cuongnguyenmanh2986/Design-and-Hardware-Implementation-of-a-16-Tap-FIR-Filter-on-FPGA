%% =====================================================================
%% compare_fft.m
%% So sanh dap ung pho FFT giua 2 kien truc Folded va Pipelined
%% Chay SAU KHI da co ket qua tu ModelSim: out_folded.txt, out_pipelined.txt
%% Dat 2 file .txt nay cung thu muc voi file .m nay roi chay
%% =====================================================================
clear; clc; close all;

%% ---------------- Doc ket qua tu ModelSim ----------------
y_folded    = load('out_folded.txt');
y_pipelined = load('out_pipelined.txt');

% Chuan hoa ve cung do dai (Pipelined co the co vai mau lech do latency)
n = min(length(y_folded), length(y_pipelined));
y_folded    = y_folded(1:n);
y_pipelined = y_pipelined(1:n);

%% ---------------- Tinh FFT va chuyen sang dB ----------------
Y1 = abs(fft(y_folded));
Y2 = abs(fft(y_pipelined));

Y1_db = 20*log10(Y1 / (max(Y1) + eps) + eps);
Y2_db = 20*log10(Y2 / (max(Y2) + eps) + eps);

%% ---------------- Ve bieu do so sanh ----------------
figure('Position', [100 100 900 500]);
plot(Y1_db, 'LineWidth', 1.5); hold on;
plot(Y2_db, '--', 'LineWidth', 1.5);
xlabel('Frequency bin');
ylabel('Magnitude (dB)');
title('So sanh dap ung pho: Folded vs Pipelined');
legend('Folded', 'Pipelined');
grid on;
saveas(gcf, 'fft_compare.png');
fprintf('Da luu bieu do vao fft_compare.png\n');

%% ---------------- Danh gia sai so giua 2 kien truc ----------------
mae = mean(abs(Y1_db - Y2_db));
fprintf('Sai so trung binh giua 2 dap ung pho: %.4f dB\n', mae);

if mae < 1.0
    fprintf('>> Ket luan: 2 kien truc cho dap ung loc GAN NHU GIONG NHAU (dat yeu cau de bai).\n');
else
    fprintf('>> Canh bao: sai lech dang ke - kiem tra lai do rong bit / do tre pipeline / offset mau giua 2 file ket qua.\n');
end
