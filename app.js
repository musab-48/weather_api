// API Base URL
const API_BASE = 'http://localhost/weather_api/backend';

// State Management
let currentUser = null;
let currentFavorites = [];
let isFavorite = false;

// Initialize App
document.addEventListener('DOMContentLoaded', () => {
    checkAuth();
    setupEventListeners();
});

// Check Authentication
function checkAuth() {
    const user = localStorage.getItem('user');
    if (!user) {
        window.location.href = 'login.html';
        return;
    }
    
    currentUser = JSON.parse(user);
    updateUI();
    loadFavorites();
    loadHistory();
    
    if (currentUser.role === 'admin') {
        document.getElementById('adminLink').style.display = 'block';
        loadUsers();
    }
}

// Setup Event Listeners
function setupEventListeners() {
    // Navigation
    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            const page = link.getAttribute('data-page');
            showPage(page);
        });
    });

    // Logout
    document.getElementById('logoutBtn').addEventListener('click', () => {
        localStorage.removeItem('user');
        window.location.href = 'login.html';
    });

    // Search
    document.getElementById('searchBtn').addEventListener('click', searchWeather);
    document.getElementById('cityInput').addEventListener('keypress', (e) => {
        if (e.key === 'Enter') searchWeather();
    });

    // Favorite Button
    document.getElementById('favoriteBtn').addEventListener('click', toggleFavorite);

    // Admin
    document.getElementById('refreshUsersBtn')?.addEventListener('click', loadUsers);
}

// Update UI
function updateUI() {
    if (currentUser) {
        document.getElementById('userInfo').textContent = 
            `${currentUser.full_name} (${currentUser.email})`;
    }
}

// Show Page
function showPage(pageName) {
    document.querySelectorAll('.page').forEach(page => {
        page.classList.remove('active');
    });
    document.querySelectorAll('.nav-link').forEach(link => {
        link.classList.remove('active');
    });

    const pageElement = document.getElementById(`${pageName}Page`);
    if (pageElement) {
        pageElement.classList.add('active');
    }

    const navLink = document.querySelector(`[data-page="${pageName}"]`);
    if (navLink) {
        navLink.classList.add('active');
    }

    if (pageName === 'admin') {
        loadUsers();
    }
}

// Search Weather
async function searchWeather() {
    const city = document.getElementById('cityInput').value.trim();
    const country = document.getElementById('countryInput').value.trim();

    if (!city) {
        showError('Please enter a city name');
        return;
    }

    showLoading(true);
    hideError();

    try {
        let url = `${API_BASE}/weather/get_weather.php?city=${encodeURIComponent(city)}`;
        if (country) {
            url += `&country=${encodeURIComponent(country)}`;
        }

        const response = await fetch(url);
        const data = await response.json();

        if (data.status) {
            displayWeather(data.data);
            // Save search history if user is logged in
            if (currentUser) {
                saveSearchHistory(city, data.data.country);
            }
            // Check if favorite
            checkIfFavorite(city);
        } else {
            showError(data.message || 'Failed to fetch weather data');
        }
    } catch (error) {
        showError('Error fetching weather data. Please check your API key in get_weather.php');
        console.error('Error:', error);
    } finally {
        showLoading(false);
    }
}

// Display Weather
function displayWeather(data) {
    document.getElementById('weatherCity').textContent = data.city;
    document.getElementById('weatherCountry').textContent = data.country || '';
    document.getElementById('weatherTemp').textContent = data.temperature;
    document.getElementById('weatherDesc').textContent = data.description;
    document.getElementById('weatherIcon').src = 
        `https://openweathermap.org/img/wn/${data.icon}@2x.png`;
    document.getElementById('feelsLike').textContent = `${data.feels_like}°C`;
    document.getElementById('humidity').textContent = `${data.humidity}%`;
    document.getElementById('windSpeed').textContent = `${data.wind_speed} m/s`;
    document.getElementById('pressure').textContent = `${data.pressure} hPa`;
    document.getElementById('visibility').textContent = `${data.visibility} km`;
    document.getElementById('sunrise').textContent = formatTime(data.sunrise);
    document.getElementById('sunset').textContent = formatTime(data.sunset);

    document.getElementById('weatherDisplay').style.display = 'block';
}

// Format Time
function formatTime(timestamp) {
    const date = new Date(timestamp * 1000);
    return date.toLocaleTimeString('en-US', { 
        hour: '2-digit', 
        minute: '2-digit' 
    });
}

// Check If Favorite
async function checkIfFavorite(city) {
    if (!currentUser) return;

    try {
        const response = await fetch(
            `${API_BASE}/user/get_favorites.php?user_id=${currentUser.id}`
        );
        const data = await response.json();

        if (data.status) {
            isFavorite = data.favorites.some(fav => fav.city === city);
            updateFavoriteButton();
        }
    } catch (error) {
        console.error('Error checking favorite:', error);
    }
}

// Update Favorite Button
function updateFavoriteButton() {
    const btn = document.getElementById('favoriteBtn');
    const icon = btn.querySelector('i');
    
    if (isFavorite) {
        btn.classList.add('active');
        icon.classList.remove('far');
        icon.classList.add('fas');
    } else {
        btn.classList.remove('active');
        icon.classList.remove('fas');
        icon.classList.add('far');
    }
}

// Toggle Favorite
async function toggleFavorite() {
    if (!currentUser) {
        showError('Please login to save favorites');
        return;
    }

    const city = document.getElementById('weatherCity').textContent;
    const country = document.getElementById('weatherCountry').textContent;

    if (!city) {
        showError('No city selected');
        return;
    }

    try {
        if (isFavorite) {
            // Remove favorite
            const response = await fetch(`${API_BASE}/user/remove_favorite.php`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    user_id: currentUser.id,
                    city: city
                })
            });
            const data = await response.json();
            
            if (data.status) {
                isFavorite = false;
                updateFavoriteButton();
                loadFavorites();
            }
        } else {
            // Add favorite
            const response = await fetch(`${API_BASE}/user/add_favorite.php`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    user_id: currentUser.id,
                    city: city,
                    country: country
                })
            });
            const data = await response.json();
            
            if (data.status) {
                isFavorite = true;
                updateFavoriteButton();
                loadFavorites();
            } else {
                showError(data.message);
            }
        }
    } catch (error) {
        showError('Error updating favorite');
        console.error('Error:', error);
    }
}

// Load Favorites
async function loadFavorites() {
    if (!currentUser) return;

    try {
        const response = await fetch(
            `${API_BASE}/user/get_favorites.php?user_id=${currentUser.id}`
        );
        const data = await response.json();

        if (data.status) {
            currentFavorites = data.favorites;
            displayFavorites(data.favorites);
        }
    } catch (error) {
        console.error('Error loading favorites:', error);
    }
}

// Display Favorites
function displayFavorites(favorites) {
    const container = document.getElementById('favoritesList');
    
    if (favorites.length === 0) {
        container.innerHTML = '<p class="empty-state">No favorites yet. Search for cities and add them to favorites!</p>';
        return;
    }

    container.innerHTML = favorites.map(fav => `
        <div class="favorite-item" onclick="searchFavorite('${fav.city}', '${fav.country || ''}')">
            <div class="favorite-item-header">
                <h3>${fav.city}</h3>
                <button class="btn-remove" onclick="event.stopPropagation(); removeFavorite('${fav.city}')">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <p>${fav.country || 'N/A'}</p>
            <small>Added: ${new Date(fav.created_at).toLocaleDateString()}</small>
        </div>
    `).join('');
}

// Search Favorite
function searchFavorite(city, country) {
    document.getElementById('cityInput').value = city;
    document.getElementById('countryInput').value = country;
    showPage('dashboard');
    setTimeout(() => searchWeather(), 100);
}

// Remove Favorite
async function removeFavorite(city) {
    if (!currentUser) return;

    if (!confirm(`Remove ${city} from favorites?`)) return;

    try {
        const response = await fetch(`${API_BASE}/user/remove_favorite.php`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                user_id: currentUser.id,
                city: city
            })
        });
        const data = await response.json();

        if (data.status) {
            loadFavorites();
        }
    } catch (error) {
        console.error('Error removing favorite:', error);
    }
}

// Load History
async function loadHistory() {
    if (!currentUser) return;

    try {
        const response = await fetch(
            `${API_BASE}/user/get_search_history.php?user_id=${currentUser.id}`
        );
        const data = await response.json();

        if (data.status) {
            displayHistory(data.history);
        }
    } catch (error) {
        console.error('Error loading history:', error);
    }
}

// Display History
function displayHistory(history) {
    const container = document.getElementById('historyList');
    
    if (history.length === 0) {
        container.innerHTML = '<p class="empty-state">No search history yet.</p>';
        return;
    }

    container.innerHTML = history.map(item => `
        <div class="history-item" onclick="searchFavorite('${item.city}', '${item.country || ''}')">
            <h3>${item.city}</h3>
            <p>${item.country || 'N/A'}</p>
            <small>Searched: ${new Date(item.created_at).toLocaleString()}</small>
        </div>
    `).join('');
}

// Save Search History
async function saveSearchHistory(city, country) {
    if (!currentUser) return;

    try {
        await fetch(`${API_BASE}/user/save_search.php`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                user_id: currentUser.id,
                city: city,
                country: country || ''
            })
        });
        loadHistory();
    } catch (error) {
        console.error('Error saving search:', error);
    }
}

// Load Users (Admin)
async function loadUsers() {
    if (!currentUser || currentUser.role !== 'admin') return;

    try {
        const response = await fetch(`${API_BASE}/admin/get_users.php`);
        const data = await response.json();

        if (data.status) {
            displayUsers(data.users);
        }
    } catch (error) {
        console.error('Error loading users:', error);
    }
}

// Display Users
function displayUsers(users) {
    const tbody = document.getElementById('usersTableBody');
    
    if (users.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7" class="text-center">No users found</td></tr>';
        return;
    }

    tbody.innerHTML = users.map(user => `
        <tr>
            <td>${user.id}</td>
            <td>${user.full_name}</td>
            <td>${user.email}</td>
            <td><span class="badge ${user.role === 'admin' ? 'badge-admin' : 'badge-user'}">${user.role}</span></td>
            <td><span class="badge ${user.approved ? 'badge-approved' : 'badge-pending'}">${user.approved ? 'Approved' : 'Pending'}</span></td>
            <td>${new Date(user.created_at).toLocaleDateString()}</td>
            <td>
                <button class="btn-action btn-delete" onclick="deleteUser(${user.id})">
                    <i class="fas fa-trash"></i> Delete
                </button>
            </td>
        </tr>
    `).join('');
}

// Delete User (Admin)
async function deleteUser(userId) {
    if (!currentUser || currentUser.role !== 'admin') return;
    if (currentUser.id === userId) {
        alert('You cannot delete your own account');
        return;
    }

    if (!confirm('Are you sure you want to delete this user?')) return;

    try {
        const response = await fetch(`${API_BASE}/admin/delete_user.php`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ user_id: userId })
        });
        const data = await response.json();

        if (data.status) {
            loadUsers();
        } else {
            alert(data.message || 'Failed to delete user');
        }
    } catch (error) {
        alert('Error deleting user');
        console.error('Error:', error);
    }
}

// Utility Functions
function showLoading(show) {
    document.getElementById('loadingOverlay').style.display = show ? 'flex' : 'none';
}

function showError(message) {
    const errorDiv = document.getElementById('errorMessage');
    errorDiv.textContent = message;
    errorDiv.style.display = 'block';
    setTimeout(() => {
        errorDiv.style.display = 'none';
    }, 5000);
}

function hideError() {
    document.getElementById('errorMessage').style.display = 'none';
}

