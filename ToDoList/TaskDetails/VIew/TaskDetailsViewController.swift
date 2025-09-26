//
//  TaskDetailsViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import UIKit

protocol TaskDetailsDisplayLogic: AnyObject {
    func display(prefill: TaskDetailsViewModel)
}

final class TaskDetailsViewController: UIViewController, TaskDetailsDisplayLogic {
    let presenter: TaskDetailPresentationLogic
    
    let contentView = TaskDetailsView()
    private let prefill: TaskDetailsData?
    
    init(presenter: TaskDetailPresentationLogic, prefill: TaskDetailsData?) {
        self.presenter = presenter
        self.prefill = prefill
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
        contentView.noteTextView.delegate = self
        presenter.presentPrefill(prefill)
        
        setupLayoutMonitoring()
    }
    
    private func setupLayoutMonitoring() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }
    
    @objc private func keyboardWillShow(notification: NSNotification) {
        DispatchQueue.main.async {
            self.contentView.layoutIfNeeded()
        }
    }
    
    @objc private func keyboardWillHide(notification: NSNotification) {
        DispatchQueue.main.async {
            self.contentView.layoutIfNeeded()
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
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
        presenter.onSaveTapped(title: title, note: note, id: prefill?.id)
    }
    
    func display(prefill: TaskDetailsViewModel) {
        contentView.titleField.text = prefill.title.isEmpty ? "" : prefill.title
        contentView.noteTextView.text = prefill.note.isEmpty ? "" : prefill.note
        contentView.dateLabel.text = prefill.dateText.isEmpty ? "" : prefill.dateText
        
        DispatchQueue.main.async {
            self.contentView.layoutIfNeeded()
        }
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
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let newText = (currentText as NSString).replacingCharacters(in: range, with: string)
        return newText.count <= 200
    }
}

extension TaskDetailsViewController: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        DispatchQueue.main.async {
            textView.layoutIfNeeded()
        }
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let currentText = textView.text ?? ""
        let newText = (currentText as NSString).replacingCharacters(in: range, with: text)
        return newText.count <= 2000 
    }
}
