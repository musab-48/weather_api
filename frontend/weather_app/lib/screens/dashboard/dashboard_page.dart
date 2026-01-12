import 'package:flutter/material.dart';
import '../../services/weather_service.dart';
import '../auth/login_page.dart';
import '../auth/signup_page.dart';
import '../home/forecast_page.dart';
import '../home/regions_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../services/api_service.dart';

class DashboardPage extends StatefulWidget {
  final Function(bool)? toggleTheme; // Shaqada beddelka qaabka (Theme toggle function)
  final bool isDarkMode; // Xaalada qaabka (Theme state)

  const DashboardPage({
    super.key,
    this.toggleTheme, // Shaqada beddelka qaabka (Theme toggle function)
    this.isDarkMode = true, // Asal ahaan mugdi (Default dark)
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController cityController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  Map<String, dynamic>? weatherData;
  bool loading = false;
  String? error;
  Map<String, dynamic>? currentUser;
  int _selectedIndex = 0;
  bool isFavorite = false;
  List<Map<String, dynamic>> favorites = [];
  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> history = [];
  bool isAdmin = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  bool get _isAdmin => currentUser != null && currentUser!['role'] == 'admin';

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    if (userJson != null) {
      setState(() {
        currentUser = jsonDecode(userJson);
        isAdmin = currentUser!['role'] == 'admin';
      });
      _loadFavorites();
      _loadHistory();
      if (isAdmin) {
        _loadUsers();
      }
    }
  }

  Future<void> _loadFavorites() async {
    if (currentUser == null) return;
    
    try {
      final response = await ApiService.get(
        'user/get_favorites.php?user_id=${currentUser!['id']}',
      );
      if (response['status'] == true) {
        setState(() {
          favorites = List<Map<String, dynamic>>.from(response['favorites'] ?? []);
        });
        _checkIfFavorite();
      }
    } catch (e) {
      // Silently fail
    }
  }

  Future<void> _loadHistory() async {
    if (currentUser == null) return;
    
    try {
      final response = await ApiService.get(
        'user/get_search_history.php?user_id=${currentUser!['id']}',
      );
      if (response['status'] == true) {
        setState(() {
          history = List<Map<String, dynamic>>.from(response['history'] ?? []);
        });
      }
    } catch (e) {
      // Silently fail
    }
  }

  void _checkIfFavorite() {
    if (weatherData != null && currentUser != null) {
      final city = weatherData!['city'];
      setState(() {
        isFavorite = favorites.any((fav) => fav['city'] == city);
      });
    }
  }

  Future<void> searchWeather() async {
    if (cityController.text.trim().isEmpty) {
      setState(() => error = "Please enter a city name");
      return;
    }

    setState(() {
      loading = true;
      error = null;
    });

    try {
      final data = await WeatherService.getWeather(
        cityController.text.trim(),
        country: countryController.text.trim().isEmpty 
            ? null 
            : countryController.text.trim(),
      );
      setState(() => weatherData = data);
      
      // Save search if user is logged in
      if (currentUser != null) {
        _saveSearch(cityController.text.trim(), data['country'] ?? '');
        _checkIfFavorite();
        _loadHistory(); // Reload history after search
      }
    } catch (e) {
      setState(() => error = e.toString().replaceAll('Exception: ', ''));
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> _saveSearch(String city, String country) async {
    try {
      await ApiService.post('user/save_search.php', {
        'user_id': currentUser!['id'],
        'city': city,
        'country': country,
      });
    } catch (e) {
      // Silently fail
    }
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    setState(() {
      currentUser = null;
      weatherData = null;
      favorites = [];
      isFavorite = false;
      users = [];
      history = [];
      isAdmin = false;
    });
  }

  Future<void> _loadUsers() async {
    if (!_isAdmin) return;
    
    try {
      final response = await ApiService.get('admin/get_users.php');
      if (response['status'] == true) {
        setState(() {
          users = List<Map<String, dynamic>>.from(response['users'] ?? []);
        });
      }
    } catch (e) {
      // Silently fail
    }
  }

  Future<void> _deleteUser(int userId) async {
    if (!_isAdmin || userId == currentUser!['id']) {
      // Can't delete yourself
      return;
    }

    try {
      await ApiService.post('admin/delete_user.php', {
        'user_id': userId,
      });
      _loadUsers();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User deleted successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  Future<void> _toggleFavorite() async {
    if (currentUser == null || weatherData == null) return;

    final city = weatherData!['city'];
    final country = weatherData!['country'] ?? '';

    try {
      if (isFavorite) {
        // Remove favorite
        await ApiService.post('user/remove_favorite.php', {
          'user_id': currentUser!['id'],
          'city': city,
        });
        setState(() {
          isFavorite = false;
          favorites.removeWhere((fav) => fav['city'] == city);
        });
      } else {
        // Add favorite
        await ApiService.post('user/add_favorite.php', {
          'user_id': currentUser!['id'],
          'city': city,
          'country': country,
        });
        setState(() {
          isFavorite = true;
          favorites.add({
            'city': city,
            'country': country,
            'created_at': DateTime.now().toIso8601String(),
          });
        });
      }
      _loadFavorites(); // Reload to sync
    } catch (e) {
      // Show error if needed
    }
  }

  Widget _buildWeatherContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade700, Colors.purple.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text(
                  'Weather Dashboard',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: cityController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Enter city name (e.g., London, New York)",
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.2),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: countryController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Country (optional)",
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.2),
                    prefixIcon: const Icon(Icons.public, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: loading ? null : searchWeather,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            "Search Weather",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          // Error Message
          if (error != null)
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.red.shade900.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade700),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.redAccent),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      error!,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ),
                ],
              ),
            ),
          
          // Weather Display
          if (weatherData != null) ...[
            const SizedBox(height: 20),
            _buildWeatherCard(),
          ],
        ],
      ),
    );
  }

  Widget _buildWeatherCard() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade800, Colors.purple.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      weatherData!['city'] ?? '',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      weatherData!['country'] ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  if (currentUser != null)
                    IconButton(
                      onPressed: _toggleFavorite,
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.white,
                        size: 32,
                      ),
                      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
                    ),
                  if (weatherData!['icon'] != null)
                    Image.network(
                      'https://openweathermap.org/img/wn/${weatherData!['icon']}@2x.png',
                      width: 80,
                      height: 80,
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            '${weatherData!['temperature']?.toStringAsFixed(0) ?? ''}°C',
            style: const TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w300,
              color: Colors.white,
            ),
          ),
          Text(
            weatherData!['description']?.toString().toUpperCase() ?? '',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildWeatherDetail(
                  Icons.thermostat,
                  'Feels Like',
                  '${weatherData!['feels_like']?.toStringAsFixed(0) ?? ''}°C',
                ),
                _buildWeatherDetail(
                  Icons.water_drop,
                  'Humidity',
                  '${weatherData!['humidity'] ?? ''}%',
                ),
                _buildWeatherDetail(
                  Icons.air,
                  'Wind',
                  '${weatherData!['wind_speed']?.toStringAsFixed(1) ?? ''} m/s',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherDetail(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Future<void> _searchFavorite(String city, String country) async {
    cityController.text = city;
    countryController.text = country;
    setState(() => _selectedIndex = 0); // Switch to dashboard
    await searchWeather();
  }

  Future<void> _removeFavorite(String city) async {
    if (currentUser == null) return;

    try {
      await ApiService.post('user/remove_favorite.php', {
        'user_id': currentUser!['id'],
        'city': city,
      });
      _loadFavorites();
    } catch (e) {
      // Silently fail
    }
  }

  Widget _buildFavoritesPage() {
    if (currentUser == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.white54),
              const SizedBox(height: 20),
              const Text(
                'Favorites',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Please sign in to save favorites',
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),
      );
    }

    if (favorites.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 64, color: Colors.white54),
              const SizedBox(height: 20),
              const Text(
                'No Favorites Yet',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Search for cities and add them to favorites',
                style: TextStyle(color: Colors.white54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadFavorites,
      child: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final fav = favorites[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            color: const Color(0xFF16213E),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.purple.shade700],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.location_city, color: Colors.white),
              ),
              title: Text(
                fav['city'] ?? '',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fav['country'] ?? '',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Added: ${_formatDate(fav['created_at'])}',
                    style: TextStyle(fontSize: 12, color: Colors.white54),
                  ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.blue),
                    onPressed: () => _searchFavorite(
                      fav['city'] ?? '',
                      fav['country'] ?? '',
                    ),
                    tooltip: 'Search weather',
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _removeFavorite(fav['city'] ?? ''),
                    tooltip: 'Remove from favorites',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return '';
    }
  }

  Widget _buildHistoryPage() {
    if (currentUser == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.history, size: 64, color: Colors.white54),
              const SizedBox(height: 20),
              const Text(
                'Search History',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Please sign in to view history',
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),
      );
    }

    if (history.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.history, size: 64, color: Colors.white54),
              const SizedBox(height: 20),
              const Text(
                'No Search History',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Your search history will appear here',
                style: TextStyle(color: Colors.white54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadHistory,
      child: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            color: const Color(0xFF16213E),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.purple.shade700],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.search, color: Colors.white),
              ),
              title: Text(
                item['city'] ?? '',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['country'] ?? '',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Searched: ${_formatDateTime(item['created_at'])}',
                    style: TextStyle(fontSize: 12, color: Colors.white54),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.search, color: Colors.blue),
                onPressed: () => _searchFavorite(
                  item['city'] ?? '',
                  item['country'] ?? '',
                ),
                tooltip: 'Search weather again',
              ),
              onTap: () => _searchFavorite(
                item['city'] ?? '',
                item['country'] ?? '',
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatDateTime(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays == 0) {
        if (difference.inHours == 0) {
          if (difference.inMinutes == 0) {
            return 'Just now';
          }
          return '${difference.inMinutes}m ago';
        }
        return '${difference.inHours}h ago';
      } else if (difference.inDays == 1) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}d ago';
      } else {
        return '${date.day}/${date.month}/${date.year}';
      }
    } catch (e) {
      return '';
    }
  }

  Widget _buildAdminPage() {
    if (!_isAdmin) {
      return const Center(
        child: Text('Access Denied', style: TextStyle(color: Colors.red)),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadUsers,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Admin Panel',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: _loadUsers,
                tooltip: 'Refresh',
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (users.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    Icon(Icons.people_outline, size: 64, color: Colors.white54),
                    const SizedBox(height: 20),
                    Text(
                      'No users found',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
              ),
            )
          else
            ...users.map((user) => Card(
                  margin: const EdgeInsets.only(bottom: 15),
                  color: const Color(0xFF16213E),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: user['role'] == 'admin'
                          ? Colors.orange
                          : Colors.blue.shade700,
                      child: Text(
                        (user['full_name']?[0] ?? 'U').toUpperCase(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      user['full_name'] ?? '',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user['email'] ?? '',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: user['role'] == 'admin'
                                    ? Colors.orange.withOpacity(0.3)
                                    : Colors.blue.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                user['role']?.toUpperCase() ?? 'USER',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: user['role'] == 'admin'
                                      ? Colors.orange
                                      : Colors.blue.shade300,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Joined: ${_formatDate(user['created_at'])}',
                              style: TextStyle(fontSize: 12, color: Colors.white54),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: user['id'] == currentUser!['id']
                        ? const Text(
                            'You',
                            style: TextStyle(color: Colors.green),
                          )
                        : IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Delete User'),
                                  content: Text(
                                      'Are you sure you want to delete ${user['full_name']}?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        _deleteUser(user['id']);
                                      },
                                      child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                            tooltip: 'Delete user',
                          ),
                  ),
                )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // Isticmaal midabka qaabka (Use theme color)
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Badhanka beddelka qaabka (Theme toggle button)
          if (widget.toggleTheme != null)
            IconButton(
              icon: Icon(
                widget.isDarkMode ? Icons.light_mode : Icons.dark_mode, // Icon-ka qaabka (Theme icon)
                color: Theme.of(context).iconTheme.color, // Midabka icon-ka (Icon color)
              ),
              onPressed: () {
                widget.toggleTheme!(!widget.isDarkMode); // Beddel qaabka (Toggle theme)
              },
              tooltip: widget.isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode', // Tilmaanta (Tooltip)
            ),
          if (currentUser == null)
            TextButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                ).then((_) => _loadUser());
              },
              icon: const Icon(Icons.login),
              label: const Text('Sign In'),
              style: TextButton.styleFrom(foregroundColor: Colors.white),
            )
          else
            PopupMenuButton<String>(
              icon: CircleAvatar(
                child: Text(
                  currentUser!['full_name']?[0].toUpperCase() ?? 'U',
                ),
              ),
              onSelected: (value) {
                if (value == 'logout') {
                  _logout();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  enabled: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currentUser!['full_name'] ?? 'User',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        currentUser!['email'] ?? '',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem<String>(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Logout'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFF16213E),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade700, Colors.purple.shade700],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(Icons.cloud, size: 48, color: Colors.white),
                  const SizedBox(height: 10),
                  const Text(
                    'Weather App',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  if (currentUser != null) ...[
                    const SizedBox(height: 5),
                    Text(
                      currentUser!['full_name'] ?? '',
                      style: TextStyle(color: Colors.white.withOpacity(0.9)),
                    ),
                  ],
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard, color: Colors.white70),
              title: const Text('Dashboard'),
              selected: _selectedIndex == 0,
              selectedTileColor: Colors.blue.withOpacity(0.2),
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.wb_sunny, color: Colors.white70),
              title: const Text('Waqtiga Hore'),  // Forecast
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ForecastPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.map, color: Colors.white70),
              title: const Text('Gobollada'),  // Regions
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegionsPage()),
                );
              },
            ),
            if (currentUser != null) ...[
              ListTile(
                leading: const Icon(Icons.favorite, color: Colors.white70),
                title: const Text('Favorites'),
                selected: _selectedIndex == 1,
                selectedTileColor: Colors.blue.withOpacity(0.2),
                onTap: () {
                  setState(() => _selectedIndex = 1);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.history, color: Colors.white70),
                title: const Text('History'),
                selected: _selectedIndex == 2,
                selectedTileColor: Colors.blue.withOpacity(0.2),
                onTap: () {
                  setState(() => _selectedIndex = 2);
                  Navigator.pop(context);
                },
              ),
              if (_isAdmin) ...[
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.admin_panel_settings, color: Colors.orange),
                  title: const Text('Admin Panel'),
                  selected: _selectedIndex == 3,
                  selectedTileColor: Colors.orange.withOpacity(0.2),
                  onTap: () {
                    setState(() => _selectedIndex = 3);
                    Navigator.pop(context);
                  },
                ),
              ],
            ],
            const Divider(),
            if (currentUser == null)
              ListTile(
                leading: const Icon(Icons.login, color: Colors.white70),
                title: const Text('Sign In'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  ).then((_) => _loadUser());
                },
              )
            else
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(context);
                  _logout();
                },
              ),
            if (currentUser == null)
              ListTile(
                leading: const Icon(Icons.person_add, color: Colors.white70),
                title: const Text('Sign Up'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignupPage()),
                ).then((_) => _loadUser());
                },
              ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildWeatherContent(),
          _buildFavoritesPage(),
          _buildHistoryPage(),
          if (_isAdmin) _buildAdminPage() else const SizedBox(),
        ],
      ),
      bottomNavigationBar: currentUser != null
          ? BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) {
                if (index == 3 && !_isAdmin) return;
                setState(() => _selectedIndex = index);
              },
              selectedItemColor: Colors.blue.shade300,
              unselectedItemColor: Colors.white54,
              backgroundColor: const Color(0xFF16213E),
              type: BottomNavigationBarType.fixed,
              items: [
                const BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  label: 'Favorites',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.history),
                  label: 'History',
                ),
                if (_isAdmin)
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.admin_panel_settings),
                    label: 'Admin',
                  ),
              ],
            )
          : null,
    );
  }
}
