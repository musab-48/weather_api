/**
 * Regions Page / Bogga Gobollada
 * Kani waa bogga muujinaya magaalooyinka caanka ah gobollada kala duwan
 * This page displays popular cities from different regions
 */

import 'package:flutter/material.dart';  // Soo deji Flutter Material widgets / Import Flutter Material widgets
import 'forecast_page.dart';  // Soo deji bogga forecast-ka / Import forecast page

class RegionsPage extends StatelessWidget {
  const RegionsPage({super.key});

  // Liiska magaalooyinka gobollada / List of cities by regions
  final List<Map<String, dynamic>> regions = const [
    {
      'region': 'Afrika',  // Africa
      'cities': [
        {'city': 'mogadishu', 'country': 'Somalia'},
        {'city': 'Cairo', 'country': 'Egypt'},
        {'city': 'Lagos', 'country': 'Nigeria'},
        {'city': 'Nairobi', 'country': 'Kenya'},
        {'city': 'Cape Town', 'country': 'South Africa'},
        {'city': 'Casablanca', 'country': 'Morocco'},
      ],
    },
    {
      'region': 'Aasiya',  // Asia
      'cities': [
        {'city': 'Tokyo', 'country': 'Japan'},
        {'city': 'Beijing', 'country': 'China'},
        {'city': 'Mumbai', 'country': 'India'},
        {'city': 'Dubai', 'country': 'UAE'},
        {'city': 'Singapore', 'country': 'Singapore'},
        {'city': 'Seoul', 'country': 'South Korea'},
      ],
    },
    {
      'region': 'Yurub',  // Europe
      'cities': [
        {'city': 'London', 'country': 'UK'},
        {'city': 'Paris', 'country': 'France'},
        {'city': 'Berlin', 'country': 'Germany'},
        {'city': 'Rome', 'country': 'Italy'},
        {'city': 'Madrid', 'country': 'Spain'},
        {'city': 'Amsterdam', 'country': 'Netherlands'},
      ],
    },
    {
      'region': 'Ameerika Waqooyi',  // North America
      'cities': [
        {'city': 'New York', 'country': 'USA'},
        {'city': 'Los Angeles', 'country': 'USA'},
        {'city': 'Toronto', 'country': 'Canada'},
        {'city': 'Mexico City', 'country': 'Mexico'},
        {'city': 'Chicago', 'country': 'USA'},
      ],
    },
    {
      'region': 'Ameerika Koonfureed',  // South America
      'cities': [
        {'city': 'São Paulo', 'country': 'Brazil'},
        {'city': 'Buenos Aires', 'country': 'Argentina'},
        {'city': 'Lima', 'country': 'Peru'},
        {'city': 'Bogotá', 'country': 'Colombia'},
      ],
    },
    {
      'region': 'Oseyaaniya',  // Oceania
      'cities': [
        {'city': 'Sydney', 'country': 'Australia'},
        {'city': 'Melbourne', 'country': 'Australia'},
        {'city': 'Auckland', 'country': 'New Zealand'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,  // Isticmaal midabka qaabka / Use theme color
      appBar: AppBar(
        title: const Text('Cimilada Gobollada'),  // Weather by Regions
        backgroundColor: Colors.transparent,  // Midabka app bar-ka / App bar color
        elevation: 0,  // Elevation-ka / Elevation
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),  // Padding / Padding
        itemCount: regions.length,  // Tirada gobollada / Number of regions
        itemBuilder: (context, regionIndex) {
          final region = regions[regionIndex];  // Gobolka / Region
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,  // Align-ka / Alignment
            children: [
              // Magaca gobolka / Region name
              Padding(
                padding: EdgeInsets.only(bottom: 10, top: regionIndex > 0 ? 20 : 0),  // Padding / Padding
                child: Text(
                  region['region'] ?? '',  // Magaca gobolka / Region name
                  style: TextStyle(
                    fontSize: 22,  // Baaxadda qoraalka / Font size
                    fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                    color: Theme.of(context).textTheme.titleLarge?.color,  // Midabka qoraalka / Text color
                  ),
                ),
              ),
              // Liiska magaalooyinka / List of cities
              ...((region['cities'] as List).map((cityData) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),  // Margin / Margin
                  color: Theme.of(context).cardColor,  // Midabka card-ka / Card color
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,  // Padding-ka xagga / Horizontal padding
                      vertical: 10,  // Padding-ka xagga / Vertical padding
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(10),  // Padding / Padding
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade700, Colors.purple.shade700],  // Gradient colors
                        ),
                        borderRadius: BorderRadius.circular(10),  // Wareegga geesaha / Border radius
                      ),
                      child: const Icon(
                        Icons.location_city,  // Icon-ka magaalada / City icon
                        color: Colors.white,  // Midabka icon-ka / Icon color
                      ),
                    ),
                    title: Text(
                      cityData['city'] ?? '',  // Magaca magaalada / City name
                      style: TextStyle(
                        fontSize: 18,  // Baaxadda qoraalka / Font size
                        fontWeight: FontWeight.bold,  // Culuska qoraalka / Font weight
                        color: Theme.of(context).textTheme.titleMedium?.color,  // Midabka qoraalka / Text color
                      ),
                    ),
                    subtitle: Text(
                      cityData['country'] ?? '',  // Wadanka / Country
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),  // Midabka qoraalka / Text color
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,  // Icon-ka raadinta / Arrow icon
                      size: 16,  // Baaxadda icon-ka / Icon size
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.5),  // Midabka icon-ka / Icon color
                    ),
                    onTap: () {
                      // Ku qaado bogga forecast-ka / Navigate to forecast page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ForecastPage(
                            initialCity: cityData['city'],  // Magaca magaalada / City name
                            initialCountry: cityData['country'],  // Wadanka / Country
                          ),
                        ),
                      );
                    },
                  ),
                );
              }).toList()),
            ],
          );
        },
      ),
    );
  }
}
