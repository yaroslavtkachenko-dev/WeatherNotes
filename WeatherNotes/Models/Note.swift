//
//  Note.swift
//  WeatherNotes
//

import Foundation

struct Note: Identifiable, Codable {
    let id: UUID
    let text: String
    let createdAt: Date
    let weather: Weather
    
    init(id: UUID = UUID(), text: String, createdAt: Date = Date(), weather: Weather) {
        self.id = id
        self.text = text
        self.createdAt = createdAt
        self.weather = weather
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "uk_UA")
        return formatter.string(from: createdAt)
    }
    
    var shortDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        return formatter.string(from: createdAt)
    }
}

