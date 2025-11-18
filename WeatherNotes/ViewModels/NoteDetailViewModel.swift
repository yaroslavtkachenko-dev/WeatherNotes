//
//  NoteDetailViewModel.swift
//  WeatherNotes
//

import Foundation
import Combine

class NoteDetailViewModel: ObservableObject {
    let note: Note
    
    init(note: Note) {
        self.note = note
    }
    
    var title: String {
        note.text
    }
    
    var dateTime: String {
        note.formattedDate
    }
    
    var temperature: String {
        note.weather.temperatureString
    }
    
    var feelsLike: String {
        String(format: "Відчувається як: %.0f°C", note.weather.feelsLike)
    }
    
    var weatherDescription: String {
        note.weather.description.capitalized
    }
    
    var humidity: String {
        "Вологість: \(note.weather.humidity)%"
    }
    
    var cityName: String {
        note.weather.cityName
    }
    
    var iconURL: URL? {
        note.weather.iconURL
    }
}

