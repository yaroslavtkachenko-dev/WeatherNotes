//
//  AddNoteViewModel.swift
//  WeatherNotes
//

import Foundation
import Combine

@MainActor
class AddNoteViewModel: ObservableObject {
    @Published var noteText = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isSaved = false
    
    private let weatherService = WeatherService.shared
    private let storageService = StorageService.shared
    
    func saveNote() async {
        guard !noteText.isEmpty else {
            errorMessage = "Введіть текст замітки"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let weather = try await weatherService.fetchWeatherForKyiv()
            let note = Note(text: noteText, weather: weather)
            try storageService.saveNote(note)
            
            isSaved = true
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    var canSave: Bool {
        !noteText.isEmpty && !isLoading
    }
}

