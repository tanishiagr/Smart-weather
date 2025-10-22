# Smart Weather Dashboard

A comprehensive Java Swing application for real-time weather prediction and logging with a modern, Google Weather-inspired interface.

## 🌟 Features

### ✅ Core Functionality
- **Real-time Weather Search**: Search for weather information by city name
- **Current Weather Display**: Shows temperature, humidity, wind speed, precipitation, and weather conditions
- **Hourly Forecast**: 24-hour weather predictions with detailed information
- **10-Day Forecast**: Extended weather forecast with daily summaries
- **Weather History**: Database-stored history of all weather searches
- **Emergency Alert System**: SOS functionality for severe weather alerts

### 🎨 Modern UI Design
- **Google Weather-inspired Interface**: Clean, modern design with intuitive layout
- **Tabbed Navigation**: Easy switching between Home, Forecast, History, and SOS tabs
- **Real-time Clock**: Live date and time display
- **Weather Icons**: Visual representation of different weather conditions
- **Responsive Layout**: Adapts to different window sizes
- **Color-coded Elements**: Intuitive color scheme for better user experience

### 🗄️ Database Integration
- **MySQL Database**: Full JDBC connectivity with weather_app database
- **Automatic Data Storage**: All weather searches are automatically saved
- **History Management**: View, refresh, and clear weather history
- **Data Persistence**: Weather data persists between application sessions

## 🛠️ Technology Stack

- **Java 17**: Modern Java features and performance
- **Java Swing**: Cross-platform GUI framework
- **MySQL**: Relational database for data storage
- **JDBC**: Database connectivity and operations
- **MVC Architecture**: Clean separation of concerns

## 📋 Prerequisites

1. **Java 17 or higher**
2. **MySQL Server** (version 8.0 or higher)
3. **Maven** (for building the project)

## 🚀 Installation & Setup

### 1. Database Setup

1. Install MySQL Server on your system
2. Create a MySQL user and database:
   ```sql
   CREATE DATABASE weather_app;
   CREATE USER 'weather_user'@'localhost' IDENTIFIED BY 'your_password';
   GRANT ALL PRIVILEGES ON weather_app.* TO 'weather_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

3. Update database credentials in `src/main/java/db/DatabaseConnection.java`:
   ```java
   private static final String DB_USER = "weather_user";
   private static final String DB_PASSWORD = "your_password";
   ```

### 2. Build and Run

1. Clone or download the project
2. Navigate to the project directory
3. Build the project:
   ```bash
   mvn clean compile
   ```

4. Run the application:
   ```bash
   mvn exec:java -Dexec.mainClass="view.WeatherDashboard"
   ```

   Or run the JAR file:
   ```bash
   mvn package
   java -jar target/smart-weather-dashboard-1.0.0.jar
   ```

## 📱 Usage Guide

### Home Tab
1. Enter a city name in the search field
2. Click "Get Weather" or press Enter
3. View current weather information including:
   - Temperature (current, min, max)
   - Weather condition with icon
   - Humidity percentage
   - Wind speed
   - Precipitation percentage

### Forecast Tab
- **24-Hour Forecast**: View hourly weather predictions for the next 24 hours
- **10-Day Forecast**: See extended weather forecast with daily summaries
- Data automatically updates when you search for a new city

### History Tab
- View all previously searched cities and their weather data
- Use "Refresh" button to reload data from database
- Use "Clear History" button to remove all stored weather data
- Data includes: City, Temperature, Condition, Humidity, Date/Time

### SOS Tab
- **Emergency Alert**: Trigger severe weather alerts (simulation)
- **Test Alert System**: Test the emergency notification system
- **Alert Log**: View all alert activities and notifications
- Simulates SMS, email, and push notifications

## 🏗️ Project Structure

```
src/main/java/
├── controller/
│   └── WeatherController.java          # Main controller for business logic
├── db/
│   ├── DatabaseConnection.java         # Database connection management
│   └── WeatherHistoryDAO.java          # Data access object for weather history
├── model/
│   ├── WeatherData.java                # Weather data model
│   └── WeatherHistory.java             # Weather history model
├── service/
│   └── WeatherService.java             # Mock weather service (simulates API)
└── view/
    ├── WeatherDashboard.java           # Main application window
    ├── HomePanel.java                  # Home tab with weather search
    ├── ForecastPanel.java              # Forecast tab with predictions
    ├── HistoryPanel.java               # History tab with database data
    └── SOSPanel.java                   # Emergency alert system
```

## 🧪 Testing

### Test Cities
The application works with any city name, but here are some recommended test cities:
- Chennai
- Delhi
- Mumbai
- Bangalore
- Kolkata
- Hyderabad
- Pune

### Database Testing
1. Search for weather in different cities
2. Check the History tab to verify data is being saved
3. Use the Refresh button to reload data from database
4. Test the Clear History functionality

## 🔧 Configuration

### Database Configuration
Edit `src/main/java/db/DatabaseConnection.java` to modify:
- Database URL
- Username and password
- Connection parameters

### Weather Service
The application uses a mock weather service. To integrate with a real API:
1. Modify `src/main/java/service/WeatherService.java`
2. Add API key and endpoint configuration
3. Implement real HTTP requests

## 🐛 Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Verify MySQL server is running
   - Check database credentials
   - Ensure database and user exist

2. **Application Won't Start**
   - Verify Java 17 is installed
   - Check Maven dependencies
   - Review console error messages

3. **No Weather Data**
   - Check internet connection (for real API)
   - Verify city name spelling
   - Check console for error messages

## 📄 License

This project is developed as a demonstration application. Feel free to use and modify for educational purposes.

## 👥 Development Team

Developed by Smart Weather Team as a comprehensive Java Swing application demonstrating modern UI design, database integration, and MVC architecture.

---

**Note**: This application uses mock weather data for demonstration purposes. In a production environment, integrate with a real weather API like OpenWeatherMap.
