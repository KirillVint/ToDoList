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
    func syncTasksFromNetwork(completion: @escaping () -> Void)
    func toggleTaskCompletion(withId id: UUID)
    func deleteTask(withId id: UUID)
}

final class TasksInteractor: TasksBusinessLogic {
    private let coreDataManager: CoreDataManaging
    private let networkManager: NetworkManaging
    private let userDefaults: UserDefaults
    
    private enum Constants {
        static let hasSyncedKey = "hasSyncedTasks"
        static let todosURL = "https://dummyjson.com/todos"
    }
    
    init(coreDataManager: CoreDataManaging = CoreDataManager.shared, 
         networkManager: NetworkManaging = NetworkManager.shared, 
         userDefaults: UserDefaults = .standard) {
        self.coreDataManager = coreDataManager
        self.networkManager = networkManager
        self.userDefaults = userDefaults
    }
    
    func fetchTasks(completion: (([Note]) -> Void)?) {
        coreDataManager.fetchAllNotes { notes in
            completion?(notes)
        }
    }
    
    func syncTasksFromNetwork(completion: @escaping () -> Void) {
        if userDefaults.bool(forKey: Constants.hasSyncedKey) {
            completion()
            return
        }
        
        networkManager.fetchData(Constants.todosURL) { [weak self] (result: Result<TodoResponse, NetworkError>) in
            guard let self else { return }
            switch result {
            case .success(let response):
                self.processNetworkTodos(response.todos)
                self.userDefaults.set(true, forKey: Constants.hasSyncedKey)
                completion()
            case .failure(let error):
                print("Ошибка при загрузке задач: \(error.localizedDescription)")
                completion()
            }
        }
    }
    
    func toggleTaskCompletion(withId id: UUID) {
        coreDataManager.toggleNoteCompletion(withId: id)
    }
    
    func deleteTask(withId id: UUID) {
        coreDataManager.deleteNote(withId: id)
    }
    
    private func processNetworkTodos(_ todos: [Todo]) {
        for todo in todos {
            coreDataManager.addNewNote(
                title: todo.todo,
                note: "",
                isCompleted: todo.completed,
                id: UUID()
            )
        }
    }
}
