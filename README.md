# BookFinder – SwiftUI & Combine

BookFinder, **SwiftUI** ve **Combine** yapılarını öğrenmek amacıyla geliştirilmiş küçük bir kitap arama uygulamasıdır.

Kullanıcı kitap veya yazar adı yazdığında arama metni Combine üzerinden dinlenir, işlenir ve eşleşen kitaplar ekranda listelenir.

## Amaç

Bu projenin temel amacı Combine'ın veri akışı mantığını uygulamalı olarak öğrenmektir:

```text
Publisher → Operators → Subscriber → UI Update
```

Uygulamadaki karşılığı:

```text
searchText değişir
        ↓
@Published değeri yayınlar
        ↓
debounce
        ↓
removeDuplicates
        ↓
map ile kitaplar filtrelenir
        ↓
sink sonucu alır
        ↓
filteredBooks güncellenir
        ↓
SwiftUI listeyi yeniler
```

## Özellikler

- Kitap adına göre arama
- Yazar adına göre arama
- Büyük-küçük harf duyarsız filtreleme
- Kullanıcı yazmayı bıraktıktan sonra arama yapma
- Tekrarlanan arama değerlerini engelleme
- Sonuç bulunamadığında bilgilendirme ekranı
- Mock kitap verileriyle çalışma

## Kullanılan Teknolojiler

- Swift
- SwiftUI
- Combine
- MVVM

## Proje Yapısı

```text
BookFinder
├── Model
│   └── Book.swift
├── View
│   └── BookSearchView.swift
├── ViewModel
│   └── BookSearchViewModel.swift
└── BookFinderApp.swift
```

## Kurulum

1. Repoyu klonlayın:

```bash
git clone git@github.com:eceakcay/BookFinder-Combine.git
```

2. Proje klasörüne girin:

```bash
cd BookFinder-Combine
```

3. `BookFinder.xcodeproj` dosyasını Xcode ile açın.

4. Bir simulator veya fiziksel cihaz seçerek projeyi çalıştırın.


## Bu Projede Öğrenilen Combine Kavramları

- Publisher
- Subscriber
- Subscription
- `@Published`
- `$property`
- `debounce`
- `removeDuplicates`
- `map`
- `sink`
- `AnyCancellable`
- `Set<AnyCancellable>`
- `store(in:)`
- SwiftUI Binding ile Combine publisher arasındaki fark

## Not

Bu kadar küçük ve yerel bir liste için Combine kullanımı zorunlu değildir. Projede Combine kullanılmasının temel amacı reaktif veri akışını, operatörleri ve abonelik yaşam döngüsünü uygulamalı olarak öğrenmektir.

