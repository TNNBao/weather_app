// Tệp này định nghĩa lớp WeatherModel
// Lớp này dùng để cấu trúc dữ liệu nhận về từ API JSON.

class WeatherModel {
  final String cityName;
  final double temperature; // Nhiệt độ (đã chuyển sang độ C)
  final String condition; // Tình trạng (Mây, mưa, nắng...)
  final String icon; // Mã icon thời tiết
  final String description; // Mô tả chi tiết

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.icon,
    required this.description,
  });

  // Một factory constructor để tạo một WeatherModel từ JSON.
  // Chúng ta giả định đang dùng API của OpenWeatherMap.
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      // Lấy tên thành phố
      cityName: json['name'],

      // Lấy nhiệt độ. API trả về đơn vị Kelvin, ta trừ 273.15 để đổi sang độ C.
      temperature: (json['main']['temp'] as num).toDouble() - 273.15,

      // Lấy tình trạng thời tiết chính (ví dụ: "Clouds", "Rain")
      condition: json['weather'][0]['main'],

      // Lấy mô tả chi tiết (ví dụ: "few clouds")
      description: json['weather'][0]['description'],

      // Lấy mã icon (ví dụ: "02d")
      icon: json['weather'][0]['icon'],
    );
  }
}
