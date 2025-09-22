//
//  Note+CoreDataProperties.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 18.09.2025.
//
//

import Foundation
import CoreData

extension Note {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Note> {
        return NSFetchRequest<Note>(entityName: "Note")
    }

    @NSManaged public var title: String?
    @NSManaged public var note: String?
    @NSManaged public var date: Date?
    @NSManaged public var isCompleted: Bool
    @NSManaged public var id: UUID?
}

extension Note: Identifiable {
}
