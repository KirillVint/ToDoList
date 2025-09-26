//
//  TaskDetailsView.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import UIKit
import SnapKit

final class TaskDetailsView: UIView {
    
    let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.alwaysBounceVertical = true
        return scrollView
    }()
    
    private let contentView = UIView()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }()
    
    let titleField: UITextField = {
        let textField = UITextField()
        textField.font = .systemFont(ofSize: 34, weight: .bold)
        textField.borderStyle = .none
        textField.backgroundColor = .black
        textField.textColor = .white
        textField.clearButtonMode = .whileEditing
        return textField
    }()
    
    let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    let noteTextView: UITextView = {
        let textView = UITextView()
        textView.font = .systemFont(ofSize: 16)
        textView.textColor = .white
        textView.backgroundColor = .black
        textView.isScrollEnabled = false
        textView.textContainerInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0)
        textView.textContainer.lineFragmentPadding = 0
        return textView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .black
        addSubviews()
        addConstraints()
        setupTextFields()
    }
    
    private func setupTextFields() {
        // Ensure text fields have valid configurations
        titleField.adjustsFontSizeToFitWidth = false
        titleField.minimumFontSize = 12
        titleField.autocorrectionType = .no
        titleField.autocapitalizationType = .sentences
        
        noteTextView.autocorrectionType = .no
        noteTextView.autocapitalizationType = .sentences
        noteTextView.keyboardType = .default
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addSubviews() {
        addSubview(scrollView)
        
        scrollView.addSubview(contentView)
        
        contentView.addSubview(stackView)
        
        stackView.addArrangedSubview(titleField)
        stackView.addArrangedSubview(dateLabel)
        stackView.addArrangedSubview(noteTextView)
    }
    
    func addConstraints() {
        scrollView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        
        contentView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalToSuperview()
        }
        
        stackView.snp.makeConstraints {
            $0.top.equalToSuperview().inset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.equalToSuperview().inset(20)
        }
        
        noteTextView.snp.makeConstraints {
            $0.height.greaterThanOrEqualTo(200)
            $0.height.lessThanOrEqualTo(500)
        }
    }
}
