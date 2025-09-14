//
//  TodoViewModel.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import Foundation
import UIKit

struct TodoViewModel {
    let titleLabel: String
    let isCompleted: Bool
    let titleTextAttributes: [NSAttributedString.Key: Any]
    let titleTextColor: UIColor
    let checkButtonColor: UIColor
    let noteTextLabel: String
    let dateLabel: String
}
