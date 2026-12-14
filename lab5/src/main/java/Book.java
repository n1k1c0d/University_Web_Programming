package org.example.lab5;

/**
 * Книга.
 */
public class Book {

    private String author;
    private String title;

    /**
     * Создает книгу.
     *
     * @param author автор книги
     * @param title название книги
     */
    public Book(String author, String title) {
        this.author = author;
        this.title = title;
    }

    /**
     * Возвращает автора.
     */
    public String getAuthor() {
        return author;
    }

    /**
     * Возвращает название.
     */
    public String getTitle() {
        return title;
    }
}