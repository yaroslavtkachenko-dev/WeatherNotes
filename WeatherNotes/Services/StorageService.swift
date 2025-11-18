//
//  StorageService.swift
//  WeatherNotes
//

import Foundation
import CoreData

class StorageService {
    static let shared = StorageService()
    
    private let persistenceController = PersistenceController.shared
    
    private var context: NSManagedObjectContext {
        persistenceController.container.viewContext
    }
    
    private init() {}
    
    func saveNote(_ note: Note) throws {
        let noteEntity = NoteEntity(context: context)
        noteEntity.id = note.id
        noteEntity.text = note.text
        noteEntity.createdAt = note.createdAt
        
        let encoder = JSONEncoder()
        noteEntity.weatherData = try encoder.encode(note.weather)
        
        try context.save()
    }
    
    func fetchAllNotes() throws -> [Note] {
        let request: NSFetchRequest<NoteEntity> = NoteEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \NoteEntity.createdAt, ascending: false)]
        
        let entities = try context.fetch(request)
        let decoder = JSONDecoder()
        
        return try entities.compactMap { entity in
            guard let id = entity.id,
                  let text = entity.text,
                  let createdAt = entity.createdAt,
                  let weatherData = entity.weatherData else {
                return nil
            }
            
            let weather = try decoder.decode(Weather.self, from: weatherData)
            return Note(id: id, text: text, createdAt: createdAt, weather: weather)
        }
    }
    
    func deleteNote(_ note: Note) throws {
        let request: NSFetchRequest<NoteEntity> = NoteEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", note.id as CVarArg)
        
        let entities = try context.fetch(request)
        entities.forEach { context.delete($0) }
        
        try context.save()
    }
}

