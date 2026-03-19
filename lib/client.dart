import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/response_articles.dart';

class Client {
  static Future<List<Article>> fetchArticle() async {
    const url =
        "https://newsapi.org/v2/everything?q=Indonesia&sources?country=id&apiKey=64aaf51fb42548e3842fad6b516bcc9b";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      // If the server did return a 200 OK response,
      //// then parse the JSON.
      Map<String, dynamic> responseBody = jsonDecode(response.body);
      ResponseArticles responseArticles =
          ResponseArticles.fromJson(responseBody);
      return responseArticles.articles;
    } else {
      // If the server did not return a 200 OK response,
      //// then throw an exception.
      throw Exception('Failed to load article');
    }
  }
}
