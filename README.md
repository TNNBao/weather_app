# Weather App

A basic Flutter project that works with REST APIs and gets the user's location.

## Features

- Automatically fetch the user's current location (using geolocator).
- Fetch live weather data from OpenWeatherMap.org (using http).
- Display asynchronous information using FutureBuilder.
- Handle loading and error states.
- Display city name, temperature, description, and weather icon.
- Includes a "Refresh" button to update data.

## Install and Run the App

1. Clone Project

```bash
git clone https://github.com/TNNBao/weather_app.git
cd weather_app
```

2. Create API Key

Go to https://openweathermap.org/ → Sign up/Login → Get a free API key.

At the root directory (same level as pubspec.yaml), create a file named .env:

```bash
# Replace your_actual_api_key_here with the key you just got
NEWS_API_KEY=your_actual_api_key_here
```

(Note: The lib/services/weather_service.dart file must be updated to read this key from dotenv.env['NEWS_API_KEY'])

3. Configure Permissions

This is a mandatory step for the geolocator library to work.

Android (edit android/app/src/main/AndroidManifest.xml):
Add these lines inside the <manifest> tag:

```bash
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

iOS (edit ios/Runner/Info.plist):
Add these key/string pairs inside the <dict> tag:

```bash
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs your location to display weather information.</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>This app needs your location to display weather information.</string>
```

4. Install Packages

```bash
flutter pub get
```

5. Run the App

```bash
flutter run
```

Select a device from the list to launch the app.
