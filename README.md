# MATLAB Image Processing Pipeline

Bilişim Matematiği dersi kapsamında geliştirilmiş, temel görüntü işleme yöntemlerini adım adım uygulayan ve karşılaştıran bir MATLAB projesi.

## 📌 İçerik

| Modül | Açıklama |
|-------|----------|
| Gri Tonlama | ITU-R BT.601 formülüyle RGB → Grayscale dönüşümü |
| Histogram Eşitleme | CDF tabanlı kontrast iyileştirme |
| Gürültü & Filtreleme | Gaussian gürültü + Mean / Gaussian filtre karşılaştırması |
| Kenar Tespiti | Sobel, Prewitt ve Canny yöntemleri yan yana |
| Kalite Metrikleri | MSE ve PSNR ile sayısal performans ölçümü |

## 🚀 Çalıştırma

```matlab
% MATLAB'da main.m dosyasını açıp çalıştır:
run('main.m')
```

Ekstra toolbox gerekmez — sadece Image Processing Toolbox (Canny için).

## 📁 Proje Yapısı

```
├── main.m                      # Ana çalıştırma dosyası
└── functions/
    ├── rgb2gray_manual.m       # Modül 1: Gri tonlama
    ├── histogram_equalize.m    # Modül 2: Histogram eşitleme
    ├── add_noise.m             # Modül 3a: Gürültü ekleme
    ├── apply_filter.m          # Modül 3b: Filtreleme
    ├── edge_detection.m        # Modül 4: Kenar tespiti
    └── calculate_metrics.m     # Modül 5: MSE & PSNR
```

## 🧮 Kullanılan Yöntemler

**Gri Tonlama:**  
`Gray = 0.2989·R + 0.5870·G + 0.1140·B`

**Histogram Eşitleme:**  
`yeni_değer = round((CDF(v) - CDF_min) / (N - CDF_min) × 255)`

**MSE & PSNR:**  
`MSE = (1/MN) · Σ[f(x,y) - g(x,y)]²`  
`PSNR = 10 · log₁₀(255² / MSE)` (dB)

## 📊 Örnek Çıktı (Konsol)

```
Görüntü yüklendi: 384x512 piksel, 3 kanal

  Kalite Metrikleri:
  Gürültülü            | MSE:   624.50 | PSNR:  20.17 dB
  Mean Filtre          | MSE:   142.30 | PSNR:  26.60 dB
  Gaussian Filtre      | MSE:    98.15 | PSNR:  28.21 dB
```
