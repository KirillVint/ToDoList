//
//  TaskCell.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

final class TaskCell: UITableViewCell {
    
    var onToggleCompletion: ((UUID) -> Void)?
    
    private let checkBoxButton: UIButton = {
        let checkBox = UIButton()
        checkBox.layer.cornerRadius = 12
        checkBox.layer.borderWidth = 2
        checkBox.layer.borderColor = UIColor.systemGray.cgColor
        
        let configuration = UIImage.SymbolConfiguration(pointSize: 12)
        let checkmarkImage = UIImage(systemName: "checkmark", withConfiguration: configuration)
        checkBox.setImage(checkmarkImage, for: .normal)
        checkBox.tintColor = .systemYellow
        return checkBox
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white
        return label
    }()
    
    private let noteTextLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 2
        label.textColor = .white
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray
        return label
    }()
    
    let separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray
        return view
    }()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 6
        return stackView
    }()
    
    override init (style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        addViews()
        addConstraints()
        setupActions()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addViews() {
        contentView.addSubview(checkBoxButton)
        contentView.addSubview(stackView)
        contentView.addSubview(separatorView)
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(noteTextLabel)
        stackView.addArrangedSubview(dateLabel)
    }
    
    private func addConstraints() {
        checkBoxButton.snp.makeConstraints{
            $0.top.equalToSuperview().inset(12)
            $0.leading.equalToSuperview().inset(20)
            $0.height.width.equalTo(24)
        }
        
        stackView.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(12)
            $0.leading.equalTo(checkBoxButton.snp.trailing).inset(-8)
            $0.trailing.equalToSuperview().inset(20)
        }
        
        separatorView.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.equalToSuperview()
            $0.height.equalTo(1)
        }
    }
    
    private func setupActions() {
        checkBoxButton.addTarget(self, action: #selector(toggleCompletion), for: .touchUpInside)
    }
    
    @objc private func toggleCompletion() {
        guard let id = viewModelId else { return }
        onToggleCompletion?(id)
    }
    
    private var viewModelId: UUID?
    
    func configure(viewModel: TodoViewModel, id: UUID) {
        self.viewModelId = id
        titleLabel.attributedText = NSAttributedString(string: viewModel.titleLabel,
                                                       attributes: viewModel.titleTextAttributes)
        titleLabel.textColor = viewModel.titleTextColor
        
        noteTextLabel.attributedText = NSAttributedString(
            string: viewModel.noteTextLabel,
            attributes: viewModel.noteTextAttributes
        )
        
        noteTextLabel.textColor = viewModel.noteTextColor
        
        dateLabel.text = viewModel.dateLabel
        
        let configuration = UIImage.SymbolConfiguration(pointSize: 12)
        checkBoxButton.setImage(viewModel.isCompleted ? UIImage(systemName: "checkmark", withConfiguration: configuration) : nil, for: .normal)
        checkBoxButton.layer.borderColor = viewModel.checkButtonColor.cgColor
    }
}
