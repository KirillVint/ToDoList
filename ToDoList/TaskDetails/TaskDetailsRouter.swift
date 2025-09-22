//
//  TaskDetailsRouter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import UIKit

protocol TaskDetailsRoutingLogic: AnyObject {
    func routeToTaskDetails()
}

final class TaskDetailsRouter: TaskDetailsRoutingLogic {
    weak var viewController: UIViewController?
    
    func routeToTaskDetails() {
    }
}
