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
    func toggleTaskCompletion(withId id: UUID)
    func deleteTask(withId id: UUID)
    func editTask(withId id: UUID)
    func shareTask(withId id: UUID)
    func searchTasks(with query: String)
    func cancelSearch()
}

final class TasksPresenter: TasksPresentationLogic {
    weak var viewController: TasksDisplayLogic?
    
    private let interactor: TasksBusinessLogic
    private let router: TasksRoutingLogic
    private var allNotes: [Note] = []
    private var currentSearchQuery: String = ""
    private let dateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "dd.MM.yy"
        return df
    }()
    
    init(interactor: TasksBusinessLogic, router: TasksRoutingLogic) {
        self.interactor = interactor
        self.router = router
    }
    
    func presentTasks() {
        interactor.fetchTasks { [weak self] notes in
            self?.handleNotesUpdate(notes)
        }
    }
    
    func searchTasks(with query: String) {
        currentSearchQuery = query
        let filtered = filterNotes(allNotes, by: query)
        dispatchViewModels(for: filtered)
    }
    
    func cancelSearch() {
        currentSearchQuery = ""
        dispatchViewModels(for: allNotes)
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
            
            let dateText = note.date.map { dateFormatter.string(from: $0) } ?? ""
            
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
        interactor.toggleTaskCompletion(withId: id)
        refreshTasksWithCurrentSearch()
    }
    
    func deleteTask(withId id: UUID) {
        interactor.deleteTask(withId: id)
        refreshTasksWithCurrentSearch()
    }
    
    private func refreshTasksWithCurrentSearch() {
        interactor.fetchTasks { [weak self] notes in
            guard let self else { return }
            
            self.allNotes = notes
            if self.currentSearchQuery.isEmpty {
                self.dispatchViewModels(for: notes)
            } else {
                self.searchTasks(with: self.currentSearchQuery)
            }
        }
    }
    
    func navigateToDetails() {
        router.routeToTaskDetails()
    }
    
    private func handleNotesUpdate(_ notes: [Note]) {
        allNotes = notes
        let target = currentSearchQuery.isEmpty ? notes : filterNotes(notes, by: currentSearchQuery)
        dispatchViewModels(for: target)
    }
    
    private func filterNotes(_ notes: [Note], by query: String) -> [Note] {
        guard !query.isEmpty else { return notes }
        let lower = query.lowercased()
        return notes.filter { note in
            (note.title ?? "").lowercased().contains(lower) ||
            (note.note ?? "").lowercased().contains(lower)
        }
    }
    
    private func dispatchViewModels(for notes: [Note]) {
        let viewModels = createViewModels(from: notes)
        DispatchQueue.main.async { [weak self] in
            self?.viewController?.displayTasks(viewModels: viewModels)
            self?.viewController?.updateTasksCount("\(viewModels.count) Задач")
        }
    }
    
    func editTask(withId id: UUID) {
        guard let note = allNotes.first(where: { $0.id == id }) else { return }
        let data = TaskDetailsData(
            id: id,
            title: note.title ?? "",
            note: note.note ?? "",
            date: note.date ?? Date(),
            isCompleted: note.isCompleted
        )
        router.routeToTaskDetails(prefill: data)
    }
    
    func shareTask(withId id: UUID) {
        guard let note = allNotes.first(where: { $0.id == id }) else { return }
        let df = DateFormatter()
        df.dateFormat = "dd.MM.yy"
        let dateText = note.date.map { df.string(from: $0) } ?? ""
        let title = note.title ?? ""
        let body = note.note ?? ""
        let shareText = [title, body, dateText].filter { !$0.isEmpty }.joined(separator: "\n\n")
        router.presentShare(text: shareText)
    }
}
