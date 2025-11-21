// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // 修改为你的实际 API 地址
  static const String baseUrl = 'http://localhost:8000/api/books/all';
  
  // Books API
  static Future<List<dynamic>> getAllBooks() async {
    final response = await http.get(Uri.parse('$baseUrl/books/all'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load books');
    }
  }

  static Future<List<dynamic>> searchBooks({
    String? title,
    String? author,
    String? isbn,
    String? publisher,
    String? bookId,
  }) async {
    final queryParams = <String, String>{};
    if (title != null && title.isNotEmpty) queryParams['title'] = title;
    if (author != null && author.isNotEmpty) queryParams['author'] = author;
    if (isbn != null && isbn.isNotEmpty) queryParams['isbn'] = isbn;
    if (publisher != null && publisher.isNotEmpty) queryParams['publisher'] = publisher;
    if (bookId != null && bookId.isNotEmpty) queryParams['book_id'] = bookId;

    final uri = Uri.parse('$baseUrl/books/search').replace(queryParameters: queryParams);
    final response = await http.get(uri);
    
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to search books');
    }
  }

  static Future<bool> addBook({
    required String title,
    required String authors,
    required String publishers,
    required String date,
    required String isbn,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/books/add'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'title': title,
        'authors': authors,
        'publishers': publishers,
        'date': date,
        'isbn': isbn,
      }),
    );
    
    return response.statusCode == 200;
  }

  static Future<bool> updateBook({
    required String bookId,
    required String title,
    required String authors,
    required String publishers,
    required String date,
    required String isbn,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/books/update/$bookId'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'title': title,
        'authors': authors,
        'publishers': publishers,
        'date': date,
        'isbn': isbn,
      }),
    );
    
    return response.statusCode == 200;
  }

  static Future<bool> deleteBook(String bookId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/books/delete/$bookId'),
    );
    
    return response.statusCode == 200;
  }

  // Accounts API
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/accounts/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );
    
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Invalid email or password');
    } else {
      throw Exception('Login failed');
    }
  }

  static Future<bool> addAccount({
    required String email,
    required String password,
    required String userName,
    required String accType,
    required String dateOfBirth,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/accounts/add'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
        'userName': userName,
        'accType': accType,
        'dateOfBirth': dateOfBirth,
      }),
    );
    
    return response.statusCode == 200;
  }

  static Future<bool> updateAccount({
    required String email,
    required String currentPassword,
    required String newPassword,
    required String userName,
    required String accType,
    required String dateOfBirth,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/accounts/update/$email'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'userName': userName,
        'accType': accType,
        'dateOfBirth': dateOfBirth,
      }),
    );
    
    if (response.statusCode == 401) {
      throw Exception('Current password is incorrect');
    }
    
    return response.statusCode == 200;
  }

  static Future<List<dynamic>> getAllAccounts() async {
    final response = await http.get(Uri.parse('$baseUrl/accounts/all'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load accounts');
    }
  }
}