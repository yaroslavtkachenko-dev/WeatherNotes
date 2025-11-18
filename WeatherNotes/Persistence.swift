//
//  Persistence.swift
//  WeatherNotes
//
//  Created by Yaroslav Tkachenko on 18.11.2025.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    @MainActor
    static let preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        
        // Створюємо тестові замітки
        for i in 0..<5 {
            let noteEntity = NoteEntity(context: viewContext)
            noteEntity.id = UUID()
            noteEntity.text = "Тестова замітка \(i + 1)"
            noteEntity.createdAt = Date().addingTimeInterval(TimeInterval(-i * 3600))
            
            // Створюємо тестову погоду
            let testWeather = Weather(
                id: UUID(),
                temperature: Double.random(in: 15...25),
                description: "ясно",
                icon: "01d",
                cityName: "Kyiv",
                humidity: Int.random(in: 40...80),
                feelsLike: Double.random(in: 15...25)
            )
            
            if let weatherData = try? JSONEncoder().encode(testWeather) {
                noteEntity.weatherData = weatherData
            }
        }
        
        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "WeatherNotes")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores { storeDescription, error in
            if let error = error as NSError? {
                fatalError("Помилка завантаження Core Data: \(error), \(error.userInfo)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
