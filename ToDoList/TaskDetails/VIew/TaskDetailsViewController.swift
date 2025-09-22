//
//  TaskDetailsViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import UIKit

protocol TaskDetailsDisplayLogic: AnyObject {
}

final class TaskDetailsViewController: UIViewController, TaskDetailsDisplayLogic {
    let presenter: TaskDetailPresentationLogic
    
    let contentView = TaskDetailsView()
    
    init(presenter: TaskDetailPresentationLogic) {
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
        setupNavigationBar()
        clouseKeyboardOnTap()
        navigationItem.largeTitleDisplayMode = .never
        
        contentView.titleField.delegate = self
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        contentView.titleField.becomeFirstResponder()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        saveTask()
    }
    
    private func setupNavigationBar() {
        navigationController?.navigationBar.tintColor = .systemYellow
    }
    
    private func saveTask() {
        let title = contentView.titleField.text ?? ""
        let note = contentView.noteTextView.text ?? ""
        let date = Date()
        let isCompleted = false
        presenter.saveTask(title: title, note: note, date: date, isCompleted: isCompleted)
    }
    
    func clouseKeyboardOnTap() {
        let tapGestureRecognizer = UITapGestureRecognizer(target: self,
                                                          action: #selector(dismissKeyboard))
        contentView.scrollView.addGestureRecognizer(tapGestureRecognizer)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
}

extension TaskDetailsViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        contentView.noteTextView.becomeFirstResponder()
        return true
    }
}
