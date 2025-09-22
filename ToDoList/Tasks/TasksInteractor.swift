//
//  TasksInteractor.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import Foundation
import CoreData

protocol TasksBusinessLogic: AnyObject {
    func fetchTasks(completion: (([Note]) -> Void)?)
    func addTask(title: String, note: String, date: Date, completion: @escaping () -> Void)
    func syncTasksFromNetwork(completion: @escaping () -> Void)
    func toggleTaskCompletion(withId: UUID, completion: @escaping () -> Void)
}

final class TasksInteractor: TasksBusinessLogic {
    private let coreDataManager: CoreDataManager
    private let networkManager: NetworkManager
    private let userDefaults: UserDefaults
    
    init(coreDataManager: CoreDataManager = .shared, networkManager: NetworkManager = .shared) {
        self.coreDataManager = coreDataManager
        self.networkManager = networkManager
        self.userDefaults = .standard
    }
    
    func fetchTasks(completion: (([Note]) -> Void)?) {
        coreDataManager.fetchAllNotes()
        completion?(coreDataManager.notes)
    }
    
    func addTask(title: String, note: String, date: Date, completion: @escaping () -> Void) {
        coreDataManager.addNewNote(title: title, note: note, isCompleted: false)
        completion()
    }
    
    func syncTasksFromNetwork(completion: @escaping () -> Void) {
        let hasSyncedKey = "hasSyncedTasks"
        if userDefaults.bool(forKey: hasSyncedKey) {
            completion()
            return
        }
        
        networkManager.fetchData("https://dummyjson.com/todos") { [weak self] (result: Result<TodoResponse, NetworkError>) in
            guard let self else { return }
            switch result {
            case .success(let response):
                for todo in response.todos {
                    self.coreDataManager.addNewNote(
                        title: todo.todo,
                        note: "",
                        isCompleted: todo.completed
                    )
                }
                self.userDefaults.set(true, forKey: hasSyncedKey)
                completion()
            case .failure(let error):
                print("Ошибка при загрузке задач: \(error.localizedDescription)")
                completion()
            }
        }
    }
    
    func toggleTaskCompletion(withId: UUID, completion: @escaping () -> Void) {
        coreDataManager.toggleNoteCompletion(withId: withId)
        completion()
    }
}
