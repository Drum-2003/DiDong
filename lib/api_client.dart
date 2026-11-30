import 'package:dio/dio.dart';
import 'models/product.dart';
import 'models/user_profile.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  late final Dio dio;

  static String? accessToken;
  static Map<String, dynamic>? currentUserData;

  ApiClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (accessToken != null && accessToken!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $accessToken';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (e.response?.statusCode == 401) {
            clearToken();
          }
          return handler.next(e);
        },
      ),
    );
  }

  static void setToken(String token, [Map<String, dynamic>? userData]) {
    accessToken = token;
    if (userData != null) {
      currentUserData = userData;
    }
  }

  static void clearToken() {
    accessToken = null;
    currentUserData = null;
  }

  static bool get isAuthenticated =>
      accessToken != null && accessToken!.isNotEmpty;

  String _formatDioError(DioException e, String defaultMessage) {
    if (e.response?.data != null && e.response?.data is Map) {
      final msg = e.response!.data['message'];
      if (msg != null) return msg.toString();
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Hết thời gian kết nối. Vui lòng kiểm tra lại mạng.';
    }
    if (e.type == DioExceptionType.connectionError) {
      return 'Không thể kết nối đến máy chủ DummyJSON. Kiểm tra lại mạng.';
    }
    return defaultMessage;
  }

  // 1. Auth: Đăng nhập
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
          'expiresInMins': 60,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = Map<String, dynamic>.from(response.data);
        final token =
            data['accessToken']?.toString() ?? data['token']?.toString();
        if (token != null) {
          setToken(token, data);
        }
        return data;
      } else {
        throw Exception('Đăng nhập không thành công');
      }
    } on DioException catch (e) {
      throw Exception(_formatDioError(e, 'Sai tên người dùng hoặc mật khẩu'));
    }
  }

  // 2. Auth: Đăng ký (DummyJSON /users/add)
  Future<Map<String, dynamic>> register({
    required String username,
    required String password,
    required String email,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await dio.post(
        '/users/add',
        data: {
          'username': username,
          'password': password,
          'email': email,
          'firstName': firstName,
          'lastName': lastName,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Map<String, dynamic>.from(response.data);
      } else {
        throw Exception('Đăng ký không thành công');
      }
    } on DioException catch (e) {
      throw Exception(_formatDioError(e, 'Lỗi khi đăng ký tài khoản'));
    }
  }

  // 3. Profile: Lấy hồ sơ cá nhân hiện tại
  Future<UserProfile> getProfile() async {
    try {
      if (accessToken != null && accessToken!.isNotEmpty) {
        final response = await dio.get('/auth/me');
        if (response.statusCode == 200 && response.data != null) {
          final data = Map<String, dynamic>.from(response.data);
          currentUserData = data;
          return UserProfile.fromJson(data);
        }
      }
    } catch (_) {}

    if (currentUserData != null && currentUserData!['id'] != null) {
      final userId = currentUserData!['id'];
      try {
        final response = await dio.get('/users/$userId');
        if (response.statusCode == 200 && response.data != null) {
          final data = Map<String, dynamic>.from(response.data);
          return UserProfile.fromJson(data);
        }
      } catch (_) {}
      return UserProfile.fromJson(currentUserData!);
    }

    try {
      final response = await dio.get('/users/1');
      return UserProfile.fromJson(Map<String, dynamic>.from(response.data));
    } catch (e) {
      throw Exception('Không thể tải thông tin hồ sơ người dùng');
    }
  }

  // 4. Danh sách sản phẩm: Hỗ trợ tìm kiếm, phân trang và danh mục
  Future<List<Product>> getProducts({
    int limit = 30,
    int skip = 0,
    String? searchQuery,
    String? category,
  }) async {
    String endpoint;
    Map<String, dynamic> queryParams = {'limit': limit, 'skip': skip};

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      endpoint = '/products/search';
      queryParams['q'] = searchQuery.trim();
    } else if (category != null && category.isNotEmpty && category != 'Tất cả') {
      endpoint = '/products/category/$category';
    } else {
      endpoint = '/products';
    }

    try {
      final response = await dio.get(endpoint, queryParameters: queryParams);

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        if (data is Map && data['products'] is List) {
          final List list = data['products'];
          return list
              .whereType<Map<String, dynamic>>()
              .map((item) => Product.fromJson(item))
              .toList();
        }
      }
      return [];
    } on DioException catch (e) {
      throw Exception(_formatDioError(e, 'Không thể tải danh sách sản phẩm'));
    }
  }

  // 5. Chi tiết sản phẩm
  Future<Product> getProductDetails(int id) async {
    try {
      final response = await dio.get('/products/$id');
      if (response.statusCode == 200 && response.data != null) {
        return Product.fromJson(Map<String, dynamic>.from(response.data));
      } else {
        throw Exception('Không thể tải chi tiết sản phẩm');
      }
    } on DioException catch (e) {
      throw Exception(_formatDioError(e, 'Không thể tải chi tiết sản phẩm'));
    }
  }

  // 6. Danh sách các danh mục sản phẩm
  Future<List<String>> getCategories() async {
    try {
      final response = await dio.get('/products/category-list');
      if (response.statusCode == 200 && response.data is List) {
        final List list = response.data;
        return list.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return [
      'beauty',
      'fragrances',
      'furniture',
      'groceries',
      'home-decoration',
      'kitchen-accessories',
      'laptops',
      'mens-shirts',
      'mens-shoes',
      'mens-watches',
      'mobile-accessories',
      'motorcycle',
      'skin-care',
      'smartphones',
      'sports-accessories',
      'sunglasses',
      'tablets',
      'tops',
      'vehicle',
      'womens-bags',
      'womens-dresses',
      'womens-jewellery',
      'womens-shoes',
      'womens-watches',
    ];
  }
}
