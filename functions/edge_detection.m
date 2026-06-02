function [edges_sobel, edges_prewitt, edges_canny] = edge_detection(gray)
% EDGE_DETECTION - Üç farklı kenar tespit yöntemi uygular ve karşılaştırır.
%
% Kullanım:
%   [edges_sobel, edges_prewitt, edges_canny] = edge_detection(gray)
%
% Girdi:
%   gray          - MxN boyutlu uint8 gri görüntü
%
% Çıktı:
%   edges_sobel   - Sobel kenar haritası (logical)
%   edges_prewitt - Prewitt kenar haritası (logical)
%   edges_canny   - Canny kenar haritası (logical)

    gray_d = double(gray);

    % ================================================================
    % SOBEL FİLTRESİ
    % Yatay (Gx) ve dikey (Gy) gradyanları hesaplar
    % ================================================================
    Kx_sobel = [-1  0  1;
                -2  0  2;
                -1  0  1];   % Yatay kenar tespiti

    Ky_sobel = [-1 -2 -1;
                 0  0  0;
                 1  2  1];   % Dikey kenar tespiti

    Gx = conv2(gray_d, Kx_sobel, 'same');
    Gy = conv2(gray_d, Ky_sobel, 'same');

    % Gradyan büyüklüğü: sqrt(Gx^2 + Gy^2)
    G_sobel = sqrt(Gx.^2 + Gy.^2);

    % Eşikleme: belirli bir değerin üzerindeki pikseller kenar sayılır
    threshold_sobel = 0.15 * max(G_sobel(:));
    edges_sobel = G_sobel > threshold_sobel;

    % ================================================================
    % PREWITT FİLTRESİ
    % Sobel'e benzer ama daha basit katsayılar kullanır
    % ================================================================
    Kx_prewitt = [-1  0  1;
                  -1  0  1;
                  -1  0  1];

    Ky_prewitt = [-1 -1 -1;
                   0  0  0;
                   1  1  1];

    Gx_p = conv2(gray_d, Kx_prewitt, 'same');
    Gy_p = conv2(gray_d, Ky_prewitt, 'same');

    G_prewitt = sqrt(Gx_p.^2 + Gy_p.^2);

    threshold_prewitt = 0.15 * max(G_prewitt(:));
    edges_prewitt = G_prewitt > threshold_prewitt;

    % ================================================================
    % CANNY KENAR TESPİTÇİSİ
    % MATLAB'ın yerleşik edge() fonksiyonunu kullanır
    % Otomatik eşik belirleme + histerezis içerir
    % ================================================================
    edges_canny = edge(gray, 'canny');

end
