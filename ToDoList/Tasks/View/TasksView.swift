//
//  TasksView.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit
import SnapKit

class TasksView: UIView {
    
    let tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.separatorStyle = .none
        table.backgroundColor = .black
        return table
    }()
    
    let searchController = UISearchController(searchResultsController: nil)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubviews()
        addConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addSubviews() {
        addSubview(tableView)
    }
    
    func addConstraints() {
        tableView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
    }
    
}
