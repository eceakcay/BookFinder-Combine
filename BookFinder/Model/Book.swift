//
//  Book.swift
//  BookFinder
//
//  Created by Ece Akcay on 29.07.2026.
//

import Foundation

//Identifiable, SwiftUI’ın listedeki her kitabı birbirinden ayırt etmesini sağlar.
struct Book : Identifiable {
    let id = UUID()
    let title: String
    let author: String
}

extension Book {
    static let mockBooks: [Book] = [
        Book(
            title: "Harry Potter and the Philosopher's Stone",
            author: "J.K. Rowling"
        ),
        Book(
            title: "Harry Potter and the Chamber of Secrets",
            author: "J.K. Rowling"
        ),
        Book(
            title: "The Hobbit",
            author: "J.R.R. Tolkien"
        ),
        Book(
            title: "The Lord of the Rings",
            author: "J.R.R. Tolkien"
        ),
        Book(
            title: "Clean Code",
            author: "Robert C. Martin"
        ),
        Book(
            title: "The Pragmatic Programmer",
            author: "Andrew Hunt"
        ),
        Book(
            title: "1984",
            author: "George Orwell"
        ),
        Book(
            title: "Animal Farm",
            author: "George Orwell"
        )
    ]
}
