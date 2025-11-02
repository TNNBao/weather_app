import 'package:flutter/material.dart';
import 'services/weather_service.dart';
import 'models/weather_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(primarySwatch: Colors.blue, brightness: Brightness.dark),
      home: const WeatherHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  // Khởi tạo một instance của WeatherService
  // Bây giờ việc này đã an toàn vì dotenv đã được load trong main()
  final WeatherService _weatherService = WeatherService();

  // Một Future để lưu trữ dữ liệu thời tiết sẽ nhận được
  late Future<WeatherModel> _weatherFuture;

  @override
  void initState() {
    super.initState();
    // Bắt đầu gọi API ngay khi widget được tạo
    _fetchWeather();
  }

  // Hàm để gọi service và gán kết quả cho _weatherFuture
  void _fetchWeather() {
    setState(() {
      _weatherFuture = _weatherService.getWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thời tiết hiện tại'),
        actions: [
          // Nút để tải lại dữ liệu
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchWeather, // Gọi lại hàm fetchWeather
          ),
        ],
      ),
      body: Center(
        // Sử dụng FutureBuilder để xử lý trạng thái của Future
        child: FutureBuilder<WeatherModel>(
          future: _weatherFuture, // Future mà ta muốn theo dõi
          builder: (context, snapshot) {
            // Trường hợp 1: Future đang chạy (loading)
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }

            // Trường hợp 2: Future hoàn thành nhưng có lỗi
            if (snapshot.hasError) {
              // Kiểm tra lỗi có phải do API key không
              if (snapshot.error.toString().contains('YOUR_API_KEY')) {
                return const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    'Lỗi: Bạn chưa thay thế "YOUR_API_KEY" trong tệp weather_service.dart. Vui lòng kiểm tra lại.',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              // Hiển thị các lỗi khác
              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  'Đã xảy ra lỗi: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              );
            }

            // Trường hợp 3: Future hoàn thành và có dữ liệu
            if (snapshot.hasData) {
              final weather = snapshot.data!; // Lấy dữ liệu
              return _buildWeatherDisplay(weather);
            }

            // Trường hợp 4: Mặc định (không nên xảy ra)
            return const Text('Không có dữ liệu');
          },
        ),
      ),
    );
  }

  // Widget riêng để hiển thị thông tin thời tiết
  Widget _buildWeatherDisplay(WeatherModel weather) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weather.cityName,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Hiển thị icon thời tiết
          Image.network(
            _weatherService.getWeatherIconUrl(weather.icon),
            width: 100,
            height: 100,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.cloud_off, size: 100, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          Text(
            // Làm tròn nhiệt độ về 1 chữ số thập phân
            '${weather.temperature.toStringAsFixed(1)}°C',
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 8),

          Text(
            weather
                .description, // Sử dụng mô tả chi tiết (ví dụ: "mây rải rác")
            style: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
