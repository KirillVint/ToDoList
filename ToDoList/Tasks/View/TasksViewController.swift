//
//  TasksViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

// Методы которые будет дергать презентер для отображения UI
protocol TasksDisplayLogic: AnyObject {
    func displayTasks(tasks: [String])
}

final class TasksViewController: UIViewController, TasksDisplayLogic {
    let contentView = TasksView()
    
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
        presenter.presentTasks()
        setupNavigationBar()
        
        contentView.tableView.dataSource = self
        contentView.tableView.delegate = self
        
        contentView.tableView.register(TaskCell.self, forCellReuseIdentifier: "TaskCell")
    }
    
    func displayTasks(tasks: [String]) {
 
    }
    
    func buttonDidTap() {
        let task = "Task"
        presenter.navigateToDetails(task: task)
    }
    
    private func setupNavigationBar() {
        let titleLabel = UILabel()
        titleLabel.text = "Задачи"
        titleLabel.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        titleLabel.textColor = .white
        titleLabel.isUserInteractionEnabled = false
        titleLabel.sizeToFit()

        let backButton = UIBarButtonItem(customView: titleLabel)
        navigationItem.leftBarButtonItem = backButton
        
        navigationItem.searchController = contentView.searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        contentView.searchController.searchBar.searchTextField.backgroundColor = .placeholderText
    }
}

extension TasksViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath) as? TaskCell else {
            return UITableViewCell()
        }
        cell.backgroundColor = .black
        return cell
    }
}
