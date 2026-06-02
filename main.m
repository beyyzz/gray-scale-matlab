% =========================================================================
% MATLAB IMAGE PROCESSING PIPELINE
% Bilişim Matematiği Projesi
%
% Modüller:
%   1. Gri Tonlama       - RGB → Grayscale (manuel formül)
%   2. Histogram Eşitleme - Kontrast iyileştirme
%   3. Gürültü & Filtreleme - Gaussian gürültü + Mean/Gaussian filtre
%   4. Kenar Tespiti     - Sobel, Prewitt, Canny karşılaştırması
%   5. Kalite Metrikleri - MSE ve PSNR hesaplama
%
% Kullanım: main.m dosyasını MATLAB'da çalıştır (F5 veya Run butonu)
% =========================================================================

clc; clear; close all;

% Functions klasörünü MATLAB path'e ekle
addpath('functions');

% -------------------------------------------------------------------------
% GÖRÜNTÜ YÜKLE
% -------------------------------------------------------------------------
% MATLAB'ın dahili test görüntüsü kullanılıyor (ek dosya gerekmez)
% İstersen kendi görüntünü kullanabilirsin:
%   img = imread('resmin.jpg');
img = imread('peppers.png');   % MATLAB ile gelen örnek görüntü

fprintf('Görüntü yüklendi: %dx%d piksel, %d kanal\n', ...
    size(img,1), size(img,2), size(img,3));

% =========================================================================
% MODÜL 1: GRİ TONLAMA
% =========================================================================
fprintf('\n--- Modül 1: Gri Tonlama ---\n');

gray = rgb2gray_manual(img);

figure('Name', 'Modül 1 - Gri Tonlama', 'NumberTitle', 'off');
subplot(1,2,1); imshow(img);    title('Orijinal (RGB)');
subplot(1,2,2); imshow(gray);   title('Gri Tonlama (Manuel)');
sgtitle('Modül 1: RGB → Grayscale');

fprintf('Gri tonlama tamamlandı.\n');

% =========================================================================
% MODÜL 2: HİSTOGRAM EŞİTLEME
% =========================================================================
fprintf('\n--- Modül 2: Histogram Eşitleme ---\n');

eq_gray = histogram_equalize(gray);

figure('Name', 'Modül 2 - Histogram Eşitleme', 'NumberTitle', 'off');
subplot(2,2,1); imshow(gray);       title('Orijinal Gri');
subplot(2,2,2); imshow(eq_gray);    title('Histogram Eşitlenmiş');
subplot(2,2,3); imhist(gray);       title('Orijinal Histogram');
subplot(2,2,4); imhist(eq_gray);    title('Eşitlenmiş Histogram');
sgtitle('Modül 2: Histogram Eşitleme');

fprintf('Histogram eşitleme tamamlandı.\n');

% =========================================================================
% MODÜL 3: GÜRÜLTÜ EKLEME VE FİLTRELEME
% =========================================================================
fprintf('\n--- Modül 3: Gürültü ve Filtreleme ---\n');

sigma_noise = 25;                                   % Gürültü şiddeti
noisy = add_noise(gray, sigma_noise);

filtered_mean     = apply_filter(noisy, 'mean',     5);
filtered_gaussian = apply_filter(noisy, 'gaussian', 5);

figure('Name', 'Modül 3 - Filtreleme', 'NumberTitle', 'off');
subplot(1,4,1); imshow(gray);             title('Orijinal');
subplot(1,4,2); imshow(noisy);            title(sprintf('Gürültülü (σ=%d)', sigma_noise));
subplot(1,4,3); imshow(filtered_mean);    title('Mean Filtre (5x5)');
subplot(1,4,4); imshow(filtered_gaussian);title('Gaussian Filtre (5x5)');
sgtitle('Modül 3: Gürültü Ekleme ve Filtreleme');

% Metrikleri hesapla ve yazdır
[mse_noisy,  psnr_noisy]  = calculate_metrics(gray, noisy);
[mse_mean,   psnr_mean]   = calculate_metrics(gray, filtered_mean);
[mse_gauss,  psnr_gauss]  = calculate_metrics(gray, filtered_gaussian);

fprintf('\n  Kalite Metrikleri:\n');
fprintf('  %-20s | MSE: %8.2f | PSNR: %6.2f dB\n', 'Gürültülü',       mse_noisy, psnr_noisy);
fprintf('  %-20s | MSE: %8.2f | PSNR: %6.2f dB\n', 'Mean Filtre',      mse_mean,  psnr_mean);
fprintf('  %-20s | MSE: %8.2f | PSNR: %6.2f dB\n', 'Gaussian Filtre',  mse_gauss, psnr_gauss);

% =========================================================================
% MODÜL 4: KENAR TESPİTİ KARŞILAŞTIRMASI
% =========================================================================
fprintf('\n--- Modül 4: Kenar Tespiti ---\n');

[edges_sobel, edges_prewitt, edges_canny] = edge_detection(gray);

figure('Name', 'Modül 4 - Kenar Tespiti', 'NumberTitle', 'off');
subplot(1,4,1); imshow(gray);           title('Orijinal Gri');
subplot(1,4,2); imshow(edges_sobel);    title('Sobel');
subplot(1,4,3); imshow(edges_prewitt);  title('Prewitt');
subplot(1,4,4); imshow(edges_canny);    title('Canny');
sgtitle('Modül 4: Kenar Tespiti Karşılaştırması');

fprintf('Kenar tespiti tamamlandı.\n');

% =========================================================================
% ÖZET
% =========================================================================
fprintf('\n=========================================\n');
fprintf('Tüm modüller başarıyla çalıştırıldı.\n');
fprintf('Toplam 4 figür penceresi açıldı.\n');
fprintf('=========================================\n');
