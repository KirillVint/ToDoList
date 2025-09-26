//
//  TasksRouter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

protocol TasksRoutingLogic: AnyObject {
    func routeToTaskDetails()
    func routeToTaskDetails(prefill: TaskDetailsData)
    func presentShare(text: String)
}

final class TasksRouter: TasksRoutingLogic {
    weak var viewController: UIViewController?
    
    private enum Constants {
        static let popoverSize = CGSize(width: 1, height: 1)
    }
    
    func routeToTaskDetails() {
        pushTaskDetails(prefill: nil)
    }
    
    func routeToTaskDetails(prefill: TaskDetailsData) {
        pushTaskDetails(prefill: prefill)
    }
    
    func presentShare(text: String) {
        let activity = UIActivityViewController(activityItems: [text], applicationActivities: nil)
        configurePopover(for: activity)
        viewController?.present(activity, animated: true)
    }
    
    private func pushTaskDetails(prefill: TaskDetailsData?) {
        let builder = TaskDetailsBuilder()
        let vc = builder.buildModule(prefill: prefill)
        viewController?.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func configurePopover(for activity: UIActivityViewController) {
        guard let popover = activity.popoverPresentationController,
              let sourceView = viewController?.view else { return }
        
        popover.sourceView = sourceView
        popover.sourceRect = CGRect(
            x: sourceView.bounds.midX,
            y: sourceView.bounds.midY,
            width: Constants.popoverSize.width,
            height: Constants.popoverSize.height
        )
        popover.permittedArrowDirections = []
    }
}
