//
//  TaskPreviewViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 22.09.2025.
//
//

import UIKit
import SnapKit

final class TaskPreviewViewController: UIViewController {
    private let titleLabel = UILabel()
    private let noteLabel = UILabel()
    private let dateLabel = UILabel()
    private let stackView = UIStackView()
    
    private let titleText: String
    private let noteText: String
    private let dateText: String
    
    init(titleText: String, noteText: String, dateText: String) {
        self.titleText = titleText
        self.noteText = noteText
        self.dateText = dateText
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        addSubviews()
        addConstraints()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let stackViewSize = stackView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
        
        let validWidth = stackViewSize.width.isFinite && stackViewSize.width > 0 ? stackViewSize.width : 200
        let validHeight = stackViewSize.height.isFinite && stackViewSize.height > 0 ? stackViewSize.height : 100
        
        let totalWidth = validWidth + 16 * 2
        let totalHeight = validHeight + 12 * 2
        
        let finalWidth = totalWidth.isFinite && totalWidth > 0 ? totalWidth : 232
        let finalHeight = totalHeight.isFinite && totalHeight > 0 ? totalHeight : 124
        
        preferredContentSize = CGSize(width: finalWidth, height: finalHeight)
    }
    
    private func setupUI() {
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        view.backgroundColor = .black
        
        titleLabel.text = titleText
        titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0
        
        noteLabel.text = noteText
        noteLabel.font = .systemFont(ofSize: 16, weight: .regular)
        noteLabel.textColor = .white
        noteLabel.numberOfLines = 2
        
        dateLabel.text = dateText
        dateLabel.font = .systemFont(ofSize: 12, weight: .regular)
        dateLabel.textColor = .systemGray
        dateLabel.numberOfLines = 1
        
        stackView.axis = .vertical
        stackView.spacing = 6
    }
    
    func addSubviews() {
        view.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(noteLabel)
        stackView.addArrangedSubview(dateLabel)
    }
    
    func addConstraints() {
        stackView.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(12)
            $0.leading.trailing.equalToSuperview().inset(16)
        }
    }
}


