//
//  WeatherService.swift
//  WeatherNotes
//

import Foundation

enum WeatherServiceError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case networkError(Error)
    case invalidAPIKey
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Невірний URL"
        case .noData:
            return "Немає даних"
        case .decodingError:
            return "Помилка обробки даних"
        case .networkError(let error):
            return "Помилка мережі: \(error.localizedDescription)"
        case .invalidAPIKey:
            return "Невірний API ключ"
        }
    }
}

class WeatherService {
    static let shared = WeatherService()
    
    private let apiKey = "75892aaa12b445496a2570a8d236eea7"
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"
    
    private init() {}
    
    func fetchWeatherForKyiv() async throws -> Weather {
        return try await fetchWeather(city: "Kyiv")
    }
    
    func fetchWeather(city: String) async throws -> Weather {
        guard var components = URLComponents(string: baseURL) else {
            throw WeatherServiceError.invalidURL
        }
        
        components.queryItems = [
            URLQueryItem(name: "q", value: city),
            URLQueryItem(name: "appid", value: apiKey),
            URLQueryItem(name: "units", value: "metric"),
            URLQueryItem(name: "lang", value: "uk")
        ]
        
        guard let url = components.url else {
            throw WeatherServiceError.invalidURL
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 401 {
                throw WeatherServiceError.invalidAPIKey
            }
            
            let weatherResponse = try JSONDecoder().decode(WeatherResponse.self, from: data)
            return Weather(from: weatherResponse)
            
        } catch let error as DecodingError {
            throw WeatherServiceError.decodingError
        } catch {
            throw WeatherServiceError.networkError(error)
        }
    }
}

