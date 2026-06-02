function filtered = apply_filter(noisy, filter_type, kernel_size)
% APPLY_FILTER - Gürültülü görüntüye yumuşatma filtresi uygular.
%
% Kullanım:
%   filtered = apply_filter(noisy, filter_type, kernel_size)
%
% Girdi:
%   noisy       - MxN boyutlu uint8 gürültülü görüntü
%   filter_type - 'mean' veya 'gaussian'
%   kernel_size - Filtre boyutu (tek sayı olmalı, örn: 3, 5, 7)
%
% Çıktı:
%   filtered    - MxN boyutlu uint8 filtrelenmiş görüntü
%
% Filtreler:
%   Mean Filter    : Her pikseli komşularının ortalamasıyla değiştirir
%   Gaussian Filter: Ağırlıklı ortalama (merkeze yakın komşular daha etkili)

    noisy_d = double(noisy);

    if strcmp(filter_type, 'mean')
        % --- MEAN FİLTRE ---
        % kernel_size x kernel_size boyutunda eşit ağırlıklı pencere
        kernel = ones(kernel_size) / (kernel_size^2);
        filtered = conv2(noisy_d, kernel, 'same');

    elseif strcmp(filter_type, 'gaussian')
        % --- GAUSSIAN FİLTRE ---
        % Merkeze yakın pikseller daha fazla ağırlık alır
        sigma_f = kernel_size / 6;   % Standart kural: sigma = boyut/6
        half = floor(kernel_size / 2);
        [x, y] = meshgrid(-half:half, -half:half);

        % 2D Gaussian formülü
        kernel = exp(-(x.^2 + y.^2) / (2 * sigma_f^2));
        kernel = kernel / sum(kernel(:));   % Normalize et (toplam = 1)

        filtered = conv2(noisy_d, kernel, 'same');

    else
        error('Geçersiz filtre tipi. "mean" veya "gaussian" kullanın.');
    end

    % 0-255 aralığına kırp ve uint8'e çevir
    filtered = max(0, min(255, filtered));
    filtered = uint8(filtered);

end
