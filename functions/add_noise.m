function noisy = add_noise(gray, sigma)
% ADD_NOISE - Gri görüntüye Gaussian gürültü ekler.
%
% Kullanım:
%   noisy = add_noise(gray, sigma)
%
% Girdi:
%   gray  - MxN boyutlu uint8 gri görüntü
%   sigma - Gürültü standart sapması (öneri: 15-30 arası)
%           Küçük sigma → az gürültü | Büyük sigma → çok gürültü
%
% Çıktı:
%   noisy - MxN boyutlu uint8 gürültülü görüntü

    gray_d = double(gray);                  % Hesaplama için double'a çevir

    % Gaussian gürültü: ortalama 0, standart sapma sigma
    % randn → standart normal dağılım (ort=0, std=1)
    % sigma * randn → istediğimiz std'ye ölçekle
    noise = sigma * randn(size(gray_d));

    % Gürültüyü ekle ve 0-255 aralığında tut
    noisy = gray_d + noise;
    noisy = max(0, min(255, noisy));        % Değerleri kırp
    noisy = uint8(noisy);

end
