import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class NewsService {
  static const String apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      final List<String> carImages = [
        'https://images.unsplash.com/photo-1550355291-bbee04a92027?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1511919884226-fd3cad34687c?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?auto=format&fit=crop&w=900&q=80',
        'https://images.unsplash.com/photo-1502877338535-766e1452684a?auto=format&fit=crop&w=900&q=80',
      ];

      final List<String> vehicleTypes = [
        'Xe hơi',
        'Xe tải',
        'Xe bán tải',
      ];

      final List<String> carDetails = [
        'Động cơ 1.5L, số tự động, 5 chỗ',
        'Động cơ diesel, tải trọng lớn',
        'Cabin kép, gầm cao, mạnh mẽ',
      ];

      return data.take(12).map((json) {
        final int id = json['id'];
        final int index = (id - 1) % vehicleTypes.length;
        final int imageIndex = (id - 1) % carImages.length;

        return Article(
          id: id,
          title: 'Tin xe: ${json['title']}',
          description: json['body'].toString().length > 80
              ? '${json['body'].toString().substring(0, 80)}...'
              : json['body'].toString(),
          content: json['body'],
          imageUrl: carImages[imageIndex],
          publishedAt: DateTime.now().subtract(Duration(days: id)),
          vehicleType: vehicleTypes[index],
          carDetail: carDetails[index],
          price: 500000000 + id * 10000000,
        );
      }).toList();
    } else {
      throw Exception('Không thể tải dữ liệu từ API');
    }
  }
}