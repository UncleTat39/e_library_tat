// lib/models/book.dart
class Book {
  final String bookId;
  final String title;
  final String authors;
  final String publishers;
  final String date;
  final String isbn;

  Book({
    required this.bookId,
    required this.title,
    required this.authors,
    required this.publishers,
    required this.date,
    required this.isbn,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      bookId: json['book_id'].toString(),
      title: json['title'] ?? '',
      authors: json['authors'] ?? '',
      publishers: json['publishers'] ?? '',
      date: json['date'] ?? '',
      isbn: json['isbn'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'book_id': bookId,
      'title': title,
      'authors': authors,
      'publishers': publishers,
      'date': date,
      'isbn': isbn,
    };
  }
}