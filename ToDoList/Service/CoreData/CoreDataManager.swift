//
//  CoreDataManager.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 18.09.2025.
//
//

import Foundation
import CoreData
import UIKit

class CoreDataManager {
    static let shared = CoreDataManager()
    var notes = [Note]()
    
    private init() {}
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "ToDoList")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                print("Ошибка загрузки persistent store: \(error), \(error.userInfo)")
                fatalError("Unresolved error \(error), \(error.userInfo)")
            } else {
                print("Persistent store успешно загружен: \(storeDescription)")
            }
        })
        return container
    }()
    
    // MARK: - Core Data Saving support
    func saveContext() {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
                print("Контекст успешно сохранён")
            } catch {
                let nserror = error as NSError
                print("Ошибка сохранения контекста: \(nserror), \(nserror.userInfo)")
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
    
    func fetchAllNotes() {
        let req = Note.fetchRequest()
        
        req.sortDescriptors = [
            NSSortDescriptor(key: "date", ascending: false)
        ]
        do {
            let notes = try persistentContainer.viewContext.fetch(req)
            self.notes = notes
            for note in notes {
                print("Заметка: id=\(note.id?.uuidString ?? "-"), title=\(note.title ?? ""), isCompleted=\(note.isCompleted)")
            }
        } catch {
            print("Ошибка при загрузке заметок: \(error)")
            self.notes = []
        }
    }
    
    func addNewNote(title: String, note: String, isCompleted: Bool, id: UUID? = nil) {
        let newNote = Note(context: persistentContainer.viewContext)
        newNote.title = title
        newNote.note = note
        newNote.isCompleted = isCompleted
        newNote.date = Date()
        newNote.id = id ?? UUID()
        
        saveContext()
        fetchAllNotes()
    }
    
    func toggleNoteCompletion(withId: UUID) {
        let fetchRequest = Note.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", withId as CVarArg)
        do {
            if let note = try persistentContainer.viewContext.fetch(fetchRequest).first {
                print("Переключение isCompleted для заметки id=\(withId): \(note.isCompleted) -> \(!note.isCompleted)")
                note.isCompleted.toggle()
                saveContext()
                fetchAllNotes()
            } else {
                print("Ошибка: Заметка с id \(withId) не найдена")
            }
        } catch {
            print("Ошибка при обновлении заметки: \(error)")
        }
    }
}
