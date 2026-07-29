//
//  BookSearchView.swift
//  BookFinder
//
//  Created by Ece Akcay on 29.07.2026.
//

import SwiftUI

struct BookSearchView: View {
    
    @StateObject private var viewModel = BookSearchViewModel()//viewModelin değişikliklerini takip eder.
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.filteredBooks.isEmpty {
                    ContentUnavailableView(
                    "Kitap bulunamadı",
                    systemImage: "books.vertical",
                    description: Text("Farklı bir kitap veya yazar adı arayabilirsin.")
                    )
                }
                else {
                     bookList
                }
            }
            .navigationTitle("BookFinder")
            .searchable(
                text: $viewModel.searchText , //Binding yapısı
                prompt: "Kitap veya Yazar Ara"
            )
        }
    }
    
    private var bookList : some View {
        List(viewModel.filteredBooks) { book in
            VStack(alignment: .leading, spacing: 6) {
                Text(book.title)
                    .font(.headline)
                
                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)
        }
    }
}

#Preview {
    BookSearchView()
}
