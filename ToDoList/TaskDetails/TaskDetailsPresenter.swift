//
//  TaskDetailPresenter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import Foundation

protocol TaskDetailPresentationLogic: AnyObject {
    func onSaveTapped(title: String, note: String, id: UUID?)
    func presentPrefill(_ data: TaskDetailsData?)
}

final class TaskDetailPresenter: TaskDetailPresentationLogic {
    weak var viewController: TaskDetailsDisplayLogic?
    
    private let interactor: TaskDetailsBusinessLogic
    private let router: TaskDetailsRoutingLogic
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        return formatter
    }()
    
    init(interactor: TaskDetailsBusinessLogic, router: TaskDetailsRoutingLogic) {
        self.interactor = interactor
        self.router = router
    }
    
    func onSaveTapped(title: String, note: String, id: UUID?) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else { return }
        
        let date = Date()
        let isCompleted = false
        
        if let id {
            interactor.updateTask(id: id, title: trimmedTitle, note: note, date: date, isCompleted: isCompleted)
        } else {
            interactor.saveTask(title: trimmedTitle, note: note, date: date, isCompleted: isCompleted)
        }
    }
    
    func presentPrefill(_ data: TaskDetailsData?) {
        let date = data?.date ?? Date()
        let vm = TaskDetailsViewModel(
            title: data?.title ?? "",
            note: data?.note ?? "",
            dateText: dateFormatter.string(from: date)
        )
        viewController?.display(prefill: vm)
    }
}
