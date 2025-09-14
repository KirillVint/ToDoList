//
//  TasksInteractor.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

protocol TasksBusinessLogic: AnyObject {
    func fetchTasks(completion: (([Todo]) -> Void)?)
}

final class TasksInteractor: TasksBusinessLogic {
    private let networkManager: NetworkManager
        
        init(networkManager: NetworkManager = NetworkManager()) {
            self.networkManager = networkManager
        }
    
    func fetchTasks(completion: (([Todo]) -> Void)?) {
        networkManager.fetchData("https://dummyjson.com/todos") { (result: Result<TodoResponse, NetworkError>) in
            switch result {
            case .success(let response):
                completion?(response.todos)
            case .failure(let error):
                print("Ошибка при загрузке задач: \(error.localizedDescription)")
                completion?([])
            }
        }
    }
}
