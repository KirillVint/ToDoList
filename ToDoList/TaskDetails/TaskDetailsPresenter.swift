//
//  TaskDetailPresenter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import Foundation

protocol TaskDetailPresentationLogic: AnyObject {
    
    func saveTask(title: String, note: String, date: Date, isCompleted: Bool)
}

final class TaskDetailPresenter: TaskDetailPresentationLogic {
    weak var viewController: TaskDetailsDisplayLogic?
    
    private let interactor: TaskDetailsBusinessLogic
    private let router: TaskDetailsRoutingLogic
    
    init(interactor: TaskDetailsBusinessLogic, router: TaskDetailsRoutingLogic) {
        self.interactor = interactor
        self.router = router
    }
    
    func saveTask(title: String, note: String, date: Date, isCompleted: Bool) {
        guard !title.isEmpty else { return }
        interactor.saveTask(title: title, note: note, date: date, isCompleted: isCompleted)
    }
}
