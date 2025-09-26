//
//  TaskDetailsInteractor.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import Foundation
import CoreData

protocol TaskDetailsBusinessLogic: AnyObject {
    func saveTask(title: String, note: String, date: Date, isCompleted: Bool)
    func updateTask(id: UUID, title: String, note: String, date: Date, isCompleted: Bool)
}

final class TaskDetailsInteractor: TaskDetailsBusinessLogic {
    private let coreDataManager: CoreDataManaging
    
    init(coreDataManager: CoreDataManaging = CoreDataManager.shared) {
        self.coreDataManager = coreDataManager
    }
    
    func saveTask(title: String, note: String, date: Date, isCompleted: Bool) {
        coreDataManager.addNewNote(title: title, note: note, isCompleted: isCompleted, id: UUID())
    }
    
    func updateTask(id: UUID, title: String, note: String, date: Date, isCompleted: Bool) {
        coreDataManager.updateNote(id: id, title: title, note: note, date: date)
    }
}
