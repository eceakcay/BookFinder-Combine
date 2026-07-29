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

## Combine Yapısı

ViewModel içerisindeki arama akışı:

```swift
$searchText
    .map {
        $0.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
    }
    .debounce(
        for: .milliseconds(500),
        scheduler: RunLoop.main
    )
    .removeDuplicates()
    .map { [allBooks] query -> [Book] in
        guard !query.isEmpty else {
            return allBooks
        }

        return allBooks.filter { book in
            book.title.localizedCaseInsensitiveContains(query) ||
            book.author.localizedCaseInsensitiveContains(query)
        }
    }
    .sink { [weak self] books in
        self?.filteredBooks = books
    }
    .store(in: &cancellables)
```

### `@Published`

```swift
@Published var searchText: String = ""
```

Property'nin mevcut değerini saklar ve değer değiştiğinde yeni değeri Combine üzerinden yayınlar.

```swift
searchText
```

Mevcut `String` değeridir.

```swift
$searchText
```

Değişiklikleri yayınlayan Combine publisher'ıdır.

### `debounce`

```swift
.debounce(
    for: .milliseconds(500),
    scheduler: RunLoop.main
)
```

Kullanıcının her harfe basışında işlem yapılmasını engeller. Kullanıcı yazmayı 500 milisaniye bıraktığında son değer akışta devam eder.

### `removeDuplicates`

```swift
.removeDuplicates()
```

Arka arkaya gelen aynı arama değerlerinin tekrar işlenmesini önler.

### `map`

```swift
.map { query -> [Book] in
    // ...
}
```

Publisher'dan gelen `String` değerini filtrelenmiş bir `[Book]` dizisine dönüştürür.

Burada yeni kitap oluşturulmaz. Gelen arama metni, mevcut kitap listesini filtrelemek için kullanılır.

```text
String → Filtreleme → [Book]
```

### `sink`

```swift
.sink { [weak self] books in
    self?.filteredBooks = books
}
```

Combine zincirinin ürettiği son değeri alan subscriber'dır.

### `AnyCancellable`

```swift
private var cancellables = Set<AnyCancellable>()
```

Combine aboneliklerinin yaşam döngüsünü yönetir.

```swift
.store(in: &cancellables)
```

Aboneliğin ViewModel yaşadığı sürece devam etmesini sağlar. `AnyCancellable` silindiğinde veya `cancel()` çağrıldığında abonelik iptal edilir.

## SwiftUI Bağlantısı

Arama alanı ViewModel'deki `searchText` özelliğine bağlanır:

```swift
.searchable(
    text: $viewModel.searchText,
    prompt: "Kitap veya yazar ara"
)
```

Buradaki `$viewModel.searchText`, SwiftUI tarafında bir `Binding<String>` oluşturur.

Akış:

```text
Kullanıcı arama alanına yazar
        ↓
Binding, searchText değerini değiştirir
        ↓
@Published yeni değeri yayınlar
        ↓
Combine zinciri çalışır
        ↓
filteredBooks güncellenir
        ↓
SwiftUI ekranı otomatik yeniler
```

## `@MainActor`

ViewModel, SwiftUI ekranını etkileyen state değerlerini yönettiği için `@MainActor` ile işaretlenmiştir:

```swift
@MainActor
final class BookSearchViewModel: ObservableObject {
    // ...
}
```

Bu sayede UI state değişiklikleri ana aktör izolasyonu altında güvenli şekilde yönetilir.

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

## Örnek Aramalar

Uygulamada aşağıdaki kelimelerle arama yapılabilir:

```text
Harry
Rowling
Tolkien
Code
George
```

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

## Geliştirilebilecek Özellikler

- Gerçek kitap API entegrasyonu
- Loading state
- Hata yönetimi
- `URLSession.DataTaskPublisher`
- `decode`
- `tryMap`
- `receive(on:)`
- `switchToLatest`
- Kitap detay ekranı
- Favori kitaplar
- Kategori filtresi
- `Publishers.CombineLatest`

## Not

Bu kadar küçük ve yerel bir liste için Combine kullanımı zorunlu değildir. Projede Combine kullanılmasının temel amacı reaktif veri akışını, operatörleri ve abonelik yaşam döngüsünü uygulamalı olarak öğrenmektir.

