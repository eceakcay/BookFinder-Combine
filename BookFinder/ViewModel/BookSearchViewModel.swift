//
//  BookSearchViewModel.swift
//  BookFinder
//
//  Created by Ece Akcay on 29.07.2026.
//

import Foundation
import Combine

//ViewModelin işlevi -> Kullanıcının arama alanına yazdığı metni dinlemek, Combine ile işlemek, kitapları filtrelemek ve sonucu SwiftUI ekranına bildirmek.

@MainActor //SwiftUI’daki ekran değişikliklerini Main Threadde yapılmasını sağlar.
final class BookSearchViewModel: ObservableObject {//Bu sınıfın SwiftUI tarafından gözlemlenebilmesini sağlar.
    
    @Published var searchText: String = "" //@Published, değeri saklar ve değiştiğinde yeni değeri yayınlar.
    @Published private(set) var filteredBooks : [Book] = []
    
    private let allBooks: [Book]
    private var cancellables = Set<AnyCancellable>() //Combine aboneliklerinin saklandığı yer.
    
    init(books: [Book] = Book.mockBooks) {
        self.allBooks = books
        self.filteredBooks = books
        
        bindSearchText()
    }
    
    private func bindSearchText() {
        let books = allBooks
        
        $searchText //değişikliklerini yayınlayan Publisher.
            .debounce(for: .milliseconds(500) , scheduler: RunLoop.main)
            .removeDuplicates()//Arka arkaya aynı değer yayınlanırsa ikinci değerin devam etmesini engeller.
            .map { searchText -> [Book] in //map, gelen değeri başka bir değere dönüştürür.zaten var olan [Book] dizisinin uygun elemanlarını döndürür.
                
                let query = searchText.trimmingCharacters(
                    in: .whitespacesAndNewlines
                ) //boşlukları temizleme
                
                guard !query.isEmpty else {
                    return books //arama kısmı boşsa tüm kitapları döndür
                }
                
                return books.filter { book in //şartı sağlayanları döndürüyor
                    book.title.localizedCaseInsensitiveContains(query) || //büyük küçük harf duyarsızlığı
                    book.author.localizedCaseInsensitiveContains(query)
                }
            }
            .sink { [weak self] books in //combine ın ürettiği sonucu dinler ve alır. subscriber
                self?.filteredBooks = books //@published tetiklenir swiftui değişikliği fark eder
            }
            .store(in: &cancellables) //aboneliği saklar
    }
    
}
