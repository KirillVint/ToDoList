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
}

final class TaskDetailsInteractor: TaskDetailsBusinessLogic {
    private let coreDataManager: CoreDataManager
    private let networkManager: NetworkManager
    
    init(coreDataManager: CoreDataManager = .shared, networkManager: NetworkManager = .shared) {
        self.coreDataManager = coreDataManager
        self.networkManager = networkManager
    }
    
    func saveTask(title: String, note: String, date: Date, isCompleted: Bool) {
        coreDataManager.addNewNote(title: title, note: note, isCompleted: isCompleted)
    }
}
