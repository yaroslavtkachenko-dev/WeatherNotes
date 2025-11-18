//
//  NotesListViewModel.swift
//  WeatherNotes
//

import Foundation
import Combine

@MainActor
class NotesListViewModel: ObservableObject {
    @Published var notes: [Note] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let storageService = StorageService.shared
    
    init() {
        loadNotes()
    }
    
    func loadNotes() {
        isLoading = true
        errorMessage = nil
        
        do {
            notes = try storageService.fetchAllNotes()
        } catch {
            errorMessage = "Помилка завантаження: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func deleteNote(_ note: Note) {
        do {
            try storageService.deleteNote(note)
            notes.removeAll { $0.id == note.id }
        } catch {
            errorMessage = "Помилка видалення: \(error.localizedDescription)"
        }
    }
    
    func refreshNotes() {
        loadNotes()
    }
}

