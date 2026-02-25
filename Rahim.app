package com.ElOuedUniv.maktaba.data.repository

import com.ElOuedUniv.maktaba.data.model.Book
class BookRepository {
    private val booksList = listOf(
        Book(isbn = "0132350882", title = "Clean Code", nbPages = 464),
        Book(isbn = "0135957052", title = "The Pragmatic Programmer", nbPages = 352),
        Book(isbn = "0201633612", title = "Design Patterns", nbPages = 395),
        Book(isbn = "0134757599", title = "Refactoring", nbPages = 448),
        Book(isbn = "149207800X", title = "Head First Design Patterns", nbPages = 672)
    )

    fun getAllBooks(): List<Book> {
        return booksList
    }


    fun getBookByIsbn(isbn: String): Book? {
        return booksList.find { it.isbn == isbn }
    }
}
