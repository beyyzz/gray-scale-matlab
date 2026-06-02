function gray = rgb2gray_manual(img)
% RGB2GRAY_MANUAL - RGB görüntüyü gri tonlamaya manuel olarak dönüştürür.
%
% Kullanım:
%   gray = rgb2gray_manual(img)
%
% Girdi:
%   img  - MxNx3 boyutlu uint8 RGB görüntü
%
% Çıktı:
%   gray - MxN boyutlu uint8 gri görüntü
%
% Formül:
%   Gray = 0.2989*R + 0.5870*G + 0.1140*B
%   (ITU-R BT.601 standardı — insan gözünün renk duyarlılığına göre)

    % Görüntünün renkli olup olmadığını kontrol et
    if size(img, 3) ~= 3
        error('Girdi görüntüsü 3 kanallı (RGB) olmalıdır.');
    end

    % Kanalları ayır ve double'a çevir (hesaplama için)
    R = double(img(:, :, 1));
    G = double(img(:, :, 2));
    B = double(img(:, :, 3));

    % Ağırlıklı toplam ile gri görüntü oluştur
    gray = 0.2989 * R + 0.5870 * G + 0.1140 * B;

    % uint8'e geri çevir (0-255 arası piksel değerleri)
    gray = uint8(gray);

end
