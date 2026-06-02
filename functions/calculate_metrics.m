function [mse_val, psnr_val] = calculate_metrics(original, processed)
% CALCULATE_METRICS - İki görüntü arasındaki MSE ve PSNR değerlerini hesaplar.
%
% Kullanım:
%   [mse_val, psnr_val] = calculate_metrics(original, processed)
%
% Girdi:
%   original  - MxN boyutlu uint8 orijinal (referans) görüntü
%   processed - MxN boyutlu uint8 işlenmiş görüntü
%
% Çıktı:
%   mse_val  - Ortalama Karesel Hata (düşük = daha iyi)
%   psnr_val - Tepe Sinyal-Gürültü Oranı, dB cinsinden (yüksek = daha iyi)
%
% Formüller:
%   MSE  = (1/MN) * Σ [f(x,y) - g(x,y)]^2
%   PSNR = 10 * log10(MAX^2 / MSE)     MAX = 255 (uint8 için)

    % double'a çevir
    orig = double(original);
    proc = double(processed);

    % Boyut kontrolü
    if ~isequal(size(orig), size(proc))
        error('Görüntüler aynı boyutta olmalıdır.');
    end

    [M, N] = size(orig);

    % MSE hesapla
    diff = orig - proc;
    mse_val = sum(sum(diff .^ 2)) / (M * N);

    % PSNR hesapla
    if mse_val == 0
        psnr_val = Inf;   % Görüntüler aynı → sonsuz PSNR
    else
        MAX = 255;        % uint8 için maksimum piksel değeri
        psnr_val = 10 * log10(MAX^2 / mse_val);
    end

end
