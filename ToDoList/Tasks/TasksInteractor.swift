//
//  TasksInteractor.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

protocol TasksBusinessLogic: AnyObject {
    func fetchTasks(completion: (([String]) -> Void)?)
}

final class TasksInteractor: TasksBusinessLogic {
    let someService: String
    
    init(someService: String) {
        self.someService = someService
    }
    
    func fetchTasks(completion: (([String]) -> Void)?) {

    }
}
