//
//  TasksViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

protocol TasksDisplayLogic: AnyObject {
    func displayTasks(viewModels: [TodoViewModel])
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
        
        contentView.tableView.dataSource = self
        contentView.tableView.delegate = self
        
        contentView.tableView.register(TaskCell.self, forCellReuseIdentifier: "TaskCell")
        
        contentView.addTaskButton.addTarget(self, action: #selector(addTask), for: .touchUpInside)
        
        // Синхронизация данных из сети
        presenter.syncTasksFromNetwork()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        presenter.presentTasks() // Обновляем таблицу при возврате
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        contentView.tasksCountLabel.text = "\(viewModels.count) Задач"
    }
    
    func displayTasks(viewModels: [TodoViewModel]) {
        self.viewModels = viewModels
        self.contentView.tableView.reloadData()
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
            print("TasksViewController: Переключение статуса для id=\(id)")
            self?.presenter.toggleTaskCompletion(withId: id)
        }
        cell.backgroundColor = .black
        return cell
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
