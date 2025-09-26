//
//  TasksView.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit
import SnapKit

final class TasksView: UIView {
    
    let searchController = UISearchController(searchResultsController: nil)
    
    let tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.separatorStyle = .none
        table.backgroundColor = .black
        return table
    }()
    
    let bottomBarView: UIView = {
        let view = UIView()
        view.backgroundColor = .customGray
        return view
    }()
    
    let tasksCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 11, weight: .regular)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()
    
    let addTaskButton: UIButton = {
        let button = UIButton()
        let configuration = UIImage.SymbolConfiguration(pointSize: 22)
        let squareImage = UIImage(systemName: "square.and.pencil", withConfiguration: configuration)
        button.setImage(squareImage, for: .normal)
        button.tintColor = .systemYellow
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubviews()
        addConstraints()
        
        tableView.register(TaskCell.self, forCellReuseIdentifier: "TaskCell")
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addSubviews() {
        addSubview(tableView)
        addSubview(bottomBarView)
        bottomBarView.addSubview(tasksCountLabel)
        bottomBarView.addSubview(addTaskButton)
    }
    
    func addConstraints() {
        tableView.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview()
            $0.bottom.equalTo(bottomBarView.snp.top)
        }
        
        bottomBarView.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
        
        tasksCountLabel.snp.makeConstraints {
            $0.centerX.equalToSuperview()
            $0.top.equalToSuperview().inset(20.5)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(15.5)
        }
        
        addTaskButton.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(20)
            $0.centerY.equalTo(tasksCountLabel)
        }
    }
}
