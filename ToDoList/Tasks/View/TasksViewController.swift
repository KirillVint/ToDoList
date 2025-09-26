//
//  TasksViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

protocol TasksDisplayLogic: AnyObject {
    func displayTasks(viewModels: [TodoViewModel])
    func updateTasksCount(_ count: String)
}

final class TasksViewController: UIViewController, TasksDisplayLogic {
    let contentView = TasksView()
    
    private var viewModels: [TodoViewModel] = []
    
    let presenter: TasksPresentationLogic
    
    
    init(presenter: TasksPresentationLogic) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        view = contentView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        presenter.syncTasksFromNetwork()
        
        contentView.tableView.dataSource = self
        contentView.tableView.delegate = self
        
        contentView.addTaskButton.addTarget(self, action: #selector(addTask), for: .touchUpInside)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        presenter.presentTasks()
    }
    
    func displayTasks(viewModels: [TodoViewModel]) {
        self.viewModels = viewModels
        self.contentView.tableView.reloadData()
    }
    
    func updateTasksCount(_ count: String) {
        self.contentView.tasksCountLabel.text = count
    }
    
    @objc private func addTask() {
        presenter.navigateToDetails()
    }
    
    private func setupNavigationBar() {
        title = "Задачи"
        let standardAppearance = UINavigationBarAppearance()
        standardAppearance.configureWithOpaqueBackground()
        standardAppearance.backgroundColor = .black
        standardAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        standardAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        
        let scrollEdgeAppearance = UINavigationBarAppearance()
        scrollEdgeAppearance.configureWithOpaqueBackground()
        scrollEdgeAppearance.backgroundColor = .black
        scrollEdgeAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        scrollEdgeAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        
        navigationController?.navigationBar.standardAppearance = standardAppearance
        navigationController?.navigationBar.scrollEdgeAppearance = scrollEdgeAppearance
        navigationController?.navigationBar.prefersLargeTitles = true
        
        navigationItem.searchController = contentView.searchController
        
        let textField = contentView.searchController.searchBar.searchTextField
        
        textField.textColor = .white
        textField.attributedPlaceholder = NSAttributedString(
            string: "Search",
            attributes: [
                .foregroundColor: UIColor.lightGray
            ]
        )
        
        if let leftIconView = textField.leftView as? UIImageView {
            leftIconView.tintColor = .lightGray
        }
        contentView.searchController.delegate = self
        contentView.searchController.searchBar.delegate = self
    }
}

extension TasksViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModels.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath) as? TaskCell else {
            return UITableViewCell()
        }
        let viewModel = viewModels[indexPath.row]
        cell.configure(viewModel: viewModel, id: viewModel.id)
        cell.onToggleCompletion = { [weak self] id in
            self?.presenter.toggleTaskCompletion(withId: id)
        }
        cell.backgroundColor = .black
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
        let viewModel = viewModels[indexPath.row]
        return UIContextMenuConfiguration(identifier: indexPath as NSCopying, previewProvider: {
            let preview = TaskPreviewViewController(titleText: viewModel.titleLabel,
                                                    noteText: viewModel.noteTextLabel,
                                                    dateText: viewModel.dateLabel)
            preview.view.backgroundColor = .customGray
            return preview
        }, actionProvider: { [weak self] _ in
            let editAction = UIAction(title: "Редактировать", image: UIImage(systemName: "square.and.pencil")) { _ in
                self?.presenter.editTask(withId: viewModel.id)
            }
            let share = UIAction(title: "Поделиться", image: UIImage(systemName: "square.and.arrow.up")) { _ in
                self?.presenter.shareTask(withId: viewModel.id)
            }
            let delete = UIAction(title: "Удалить", image: UIImage(systemName: "trash"), attributes: .destructive) { _ in
                self?.presenter.deleteTask(withId: viewModel.id)
            }
            return UIMenu(title: "", children: [editAction, share, delete])
        })
    }
}

extension TasksViewController: UISearchControllerDelegate {
    func didDismissSearchController(_ searchController: UISearchController) {
        presenter.cancelSearch()
    }
}

extension TasksViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        presenter.searchTasks(with: searchText)
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        presenter.cancelSearch()
    }
}
