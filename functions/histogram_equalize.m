function eq_img = histogram_equalize(gray)
% HISTOGRAM_EQUALIZE - Gri görüntüye histogram eşitleme uygular.
%
% Kullanım:
%   eq_img = histogram_equalize(gray)
%
% Girdi:
%   gray   - MxN boyutlu uint8 gri görüntü
%
% Çıktı:
%   eq_img - MxN boyutlu uint8 histogram eşitlenmiş görüntü
%
% Yöntem:
%   1. Histogram hesapla (her piksel değerinin frekansı)
%   2. CDF (Kümülatif Dağılım Fonksiyonu) hesapla
%   3. CDF'yi 0-255 aralığına normalize et → yeni piksel değerleri

    gray = double(gray);          % Hesaplama için double'a çevir
    [M, N] = size(gray);          % Görüntü boyutları
    total_pixels = M * N;         % Toplam piksel sayısı

    % Adım 1: Histogram — her yoğunluk değeri (0-255) kaç kez geçiyor?
    hist_counts = zeros(1, 256);
    for val = 0:255
        hist_counts(val + 1) = sum(sum(gray == val));
        % MATLAB indexi 1'den başlar, o yüzden val+1 kullanıyoruz
    end

    % Adım 2: CDF — kümülatif toplam
    cdf = cumsum(hist_counts);

    % Adım 3: CDF'nin minimum (sıfır olmayan) değerini bul
    cdf_min = min(cdf(cdf > 0));

    % Adım 4: Normalize et ve yeni piksel değerlerini hesapla
    % Formül: yeni_değer = round((CDF(v) - CDF_min) / (toplam - CDF_min) * 255)
    lut = round((cdf - cdf_min) / (total_pixels - cdf_min) * 255);
    lut = max(0, min(255, lut));  % 0-255 aralığında tut

    % Adım 5: LUT (Look-Up Table) ile her pikseli dönüştür
    eq_img = uint8(lut(gray + 1));  % gray+1: MATLAB indexi için

end
