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

protocol CoreDataManaging {
    func fetchAllNotes(completion: @escaping ([Note]) -> Void)
    func addNewNote(title: String, note: String, isCompleted: Bool, id: UUID?)
    func toggleNoteCompletion(withId id: UUID)
    func deleteNote(withId id: UUID)
    func updateNote(id: UUID, title: String, note: String, date: Date)
    func saveContext()
}

final class CoreDataManager: CoreDataManaging {
    static let shared = CoreDataManager()
    
    private init() {
        setupCoreData()
    }
    
    private enum Constants {
        static let modelName = "ToDoList"
        static let sortKey = "date"
    }
    
    private lazy var persistentContainer = NSPersistentContainer(name: Constants.modelName)

    // MARK: - Core Data Saving support
    
    func saveContext() {
        let context = persistentContainer.viewContext
        guard context.hasChanges else { return }
        
        do {
            try context.save()
        } catch {
            print("Ошибка при сохранении контекста: \(error)")
        }
    }
    
    func fetchAllNotes(completion: @escaping ([Note]) -> Void) {
        let request = Note.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: Constants.sortKey, ascending: false)]
        
        do {
            let fetchedNotes = try persistentContainer.viewContext.fetch(request)
           completion(fetchedNotes)
        } catch {
            print("Ошибка при загрузке заметок: \(error)")
            completion([])
        }
    }
    
    func addNewNote(title: String, note: String, isCompleted: Bool, id: UUID? = nil) {
        let context = persistentContainer.viewContext
        let newNote = Note(context: context)
        newNote.title = title
        newNote.note = note
        newNote.isCompleted = isCompleted
        newNote.date = Date()
        newNote.id = id ?? UUID()
        
        saveContext()
    }
    
    func toggleNoteCompletion(withId id: UUID) {
        updateNote(withId: id) { note in
            note.isCompleted.toggle()
        }
    }

    func deleteNote(withId id: UUID) {
        updateNote(withId: id) { note in
            persistentContainer.viewContext.delete(note)
        }
    }

    func updateNote(id: UUID, title: String, note: String, date: Date) {
        updateNote(withId: id) { entity in
            entity.title = title
            entity.note = note
            entity.date = date
        }
    }
    
    // MARK: - Private Methods
    
    private func setupCoreData() {
        persistentContainer.loadPersistentStores { [unowned self] storeDescription, error in
            if let error = error {
                fatalError("Core Data failed to load store: \(error)")
            }
            
            persistentContainer.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        }
    }

    private func updateNote(withId id: UUID, action: (Note) -> Void) {
        let request = Note.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        
        do {
            if let note = try persistentContainer.viewContext.fetch(request).first {
                action(note)
                saveContext()
            }
        } catch {
            print("Ошибка при работе с заметкой: \(error)")
        }
    }
}
