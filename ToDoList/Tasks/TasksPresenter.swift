//
//  TasksPresenter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import Foundation
import UIKit

protocol TasksPresentationLogic: AnyObject {
    func presentTasks()
    func navigateToDetails()
    func syncTasksFromNetwork()
    func toggleTaskCompletion(withId: UUID)
    func searchTasks(with query: String)
    func cancelSearch()
}

final class TasksPresenter: TasksPresentationLogic {
    weak var viewController: TasksDisplayLogic?
    
    private let interactor: TasksBusinessLogic
    private let router: TasksRoutingLogic
    private var allNotes: [Note] = []
    private var currentSearchQuery: String = ""
    
    init(interactor: TasksBusinessLogic, router: TasksRoutingLogic) {
        self.interactor = interactor
        self.router = router
    }
    
    func presentTasks() {
        interactor.fetchTasks { [weak self] notes in
            guard let self else { return }
            
            self.allNotes = notes
            let viewModels = self.createViewModels(from: notes)
            
            viewController?.displayTasks(viewModels: viewModels)
        }
    }
    
    func searchTasks(with query: String) {
        currentSearchQuery = query
        
        let filteredNotes: [Note]
        if query.isEmpty {
            filteredNotes = allNotes
        } else {
            filteredNotes = allNotes.filter { note in
                let titleMatch = (note.title ?? "").lowercased().contains(query.lowercased())
                let noteMatch = (note.note ?? "").lowercased().contains(query.lowercased())
                return titleMatch || noteMatch
            }
        }
        
        let viewModels = createViewModels(from: filteredNotes)
        self.viewController?.displayTasks(viewModels: viewModels)
        
    }
    
    func cancelSearch() {
        currentSearchQuery = ""
        let viewModels = createViewModels(from: allNotes)
        self.viewController?.displayTasks(viewModels: viewModels)
    }
    
    private func createViewModels(from notes: [Note]) -> [TodoViewModel] {
        return notes.map { note in
            let isCompleted = note.isCompleted
            let titleAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 16, weight: .medium),
                .strikethroughStyle: isCompleted ? NSUnderlineStyle.single.rawValue : 0
            ]
            let noteAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 12, weight: .regular),
                .strikethroughStyle: isCompleted ? NSUnderlineStyle.single.rawValue : 0
            ]
            
            let titleColor: UIColor = isCompleted ? .systemGray : .white
            let checkColor: UIColor = isCompleted ? .systemYellow : .systemGray
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd.MM.yy"
            let dateText = note.date != nil ? dateFormatter.string(from: note.date!) : ""
            
            return TodoViewModel(
                id: note.id ?? UUID(),
                titleLabel: note.title ?? "",
                isCompleted: isCompleted,
                titleTextAttributes: titleAttributes,
                titleTextColor: titleColor,
                checkButtonColor: checkColor,
                noteTextLabel: note.note ?? "",
                noteTextAttributes: noteAttributes,
                noteTextColor: titleColor,
                dateLabel: dateText
            )
        }
    }
    
    func syncTasksFromNetwork() {
        interactor.syncTasksFromNetwork { [weak self] in
            self?.presentTasks()
        }
    }
    
    func toggleTaskCompletion(withId id: UUID) {
        interactor.toggleTaskCompletion(withId: id) { [weak self] in
            self?.refreshTasksWithCurrentSearch()
        }
    }
    
    private func refreshTasksWithCurrentSearch() {
        interactor.fetchTasks { [weak self] notes in
            guard let self else { return }
            
            self.allNotes = notes
            
            if self.currentSearchQuery.isEmpty {
                let viewModels = self.createViewModels(from: notes)
                DispatchQueue.main.async {
                    self.viewController?.displayTasks(viewModels: viewModels)
                }
            } else {
                self.searchTasks(with: self.currentSearchQuery)
            }
        }
    }
    
    func navigateToDetails() {
        router.routeToTaskDetails()
    }
}
