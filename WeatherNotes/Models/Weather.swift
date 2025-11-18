//
//  Weather.swift
//  WeatherNotes
//

import Foundation

// MARK: - Weather Response з API
struct WeatherResponse: Codable {
    let main: MainWeather
    let weather: [WeatherDescription]
    let name: String
}

struct MainWeather: Codable {
    let temp: Double
    let feelsLike: Double
    let humidity: Int
    
    enum CodingKeys: String, CodingKey {
        case temp
        case feelsLike = "feels_like"
        case humidity
    }
}

struct WeatherDescription: Codable {
    let main: String
    let description: String
    let icon: String
}

// MARK: - Weather для збереження
struct Weather: Codable, Identifiable {
    let id: UUID
    let temperature: Double
    let description: String
    let icon: String
    let cityName: String
    let humidity: Int
    let feelsLike: Double
    
    init(id: UUID = UUID(), temperature: Double, description: String, icon: String, cityName: String, humidity: Int, feelsLike: Double) {
        self.id = id
        self.temperature = temperature
        self.description = description
        self.icon = icon
        self.cityName = cityName
        self.humidity = humidity
        self.feelsLike = feelsLike
    }
    
    init(from response: WeatherResponse) {
        self.id = UUID()
        self.temperature = response.main.temp
        self.description = response.weather.first?.description ?? ""
        self.icon = response.weather.first?.icon ?? ""
        self.cityName = response.name
        self.humidity = response.main.humidity
        self.feelsLike = response.main.feelsLike
    }
    
    var temperatureString: String {
        String(format: "%.0f°C", temperature)
    }
    
    var iconURL: URL? {
        URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png")
    }
}

