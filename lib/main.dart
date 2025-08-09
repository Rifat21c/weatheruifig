import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6A1B9A), // Top purple
              Color(0xFF3E2D8F), // Bottom darker purple
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, // Center-align the main column
                children: [
                  // Removed status bar with time, battery, and Wi-Fi icons
                  const SizedBox(height: 8), // Placeholder for original status bar space
                  // Location and Max/Min (centered)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "North America",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Max: 24°C  Min: 18°C",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // 7-Days Forecasts (centered)
                  Text(
                    "7-Days Forecasts",
                    textAlign: TextAlign.center, // Center the text
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Forecast Row (centered)
                  SizedBox(
                    height: 172,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left, color: Colors.white, size: 24),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                        ),
                        Expanded(
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            children: [
                              forecastCard(
                                day: "Mon",
                                temp: "19°C",
                                imagePath: "assets/placeholder_weather.png",
                                darkColor: const Color(0xFF512DA8),
                                lightColor: const Color(0xFF9D52AC),
                              ),
                              forecastCard(
                                day: "Tue",
                                temp: "18°C",
                                imagePath: "assets/placeholder_weather.png",
                                darkColor: const Color(0xFF512DA8),
                                lightColor: const Color(0xFF9D52AC),
                              ),
                              forecastCard(
                                day: "Wed",
                                temp: "18°C",
                                imagePath: "assets/placeholder_weather.png",
                                darkColor: const Color(0xFF512DA8),
                                lightColor: const Color(0xFF9D52AC),
                              ),
                              forecastCard(
                                day: "Thu",
                                temp: "19°C",
                                imagePath: "assets/placeholder_weather.png",
                                darkColor: const Color(0xFF512DA8),
                                lightColor: const Color(0xFF9D52AC),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right, color: Colors.white, size: 24),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Air Quality Section
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                        colors: [
                          Color(0xFF9D52AC),
                          Color(0xFF512DA8),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          offset: const Offset(0, 6),
                          blurRadius: 18,
                          spreadRadius: -6,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.center_focus_weak, color: Colors.white70, size: 24),
                            const SizedBox(width: 8),
                            Text(
                              "AIR QUALITY",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "3 - Low Health Risk",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "See more",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: Colors.white70, size: 16),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Sunrise and UV Index
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      infoCard(
                        title: "SUNRISE",
                        value: "5:28 AM",
                        subtitle: "Sunset: 7:25 PM",
                        imagePath: "assets/placeholder_sunrise.png",
                        darkColor: const Color(0xFF512DA8),
                        lightColor: const Color(0xFF9D52AC),
                      ),
                      infoCard(
                        title: "UV INDEX",
                        value: "4",
                        subtitle: "Moderate",
                        imagePath: "assets/placeholder_sunrise.png",
                        darkColor: const Color(0xFF512DA8),
                        lightColor: const Color(0xFF9D52AC),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget forecastCard({
    required String day,
    required String temp,
    required String imagePath,
    required Color darkColor,
    required Color lightColor,
  }) {
    return Container(
      width: 82,
      height: 172,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [darkColor, lightColor],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: const Offset(0, 8),
            blurRadius: 20,
            spreadRadius: -10,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            temp,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Image.asset(
            imagePath,
            width: 26,
            height: 26,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.error, color: Colors.red); // Fallback if image fails
            },
          ),
          const SizedBox(height: 8),
          Text(
            day,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  static Widget infoCard({
    required String title,
    required String value,
    required String subtitle,
    required String imagePath,
    required Color darkColor,
    required Color lightColor,
  }) {
    return Container(
      width: 150,
      height: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [lightColor, darkColor],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: const Offset(0, 6),
            blurRadius: 14,
            spreadRadius: -8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                imagePath,
                width: 20,
                height: 20,
                color: Colors.white70,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error, color: Colors.red); // Fallback if image fails
                },
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 16, // Decreased from 20 to 16
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}