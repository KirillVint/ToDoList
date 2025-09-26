//
//  TaskDetailsMocks.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 25.09.2025.
//
import XCTest
import UIKit
@testable import ToDoList

class MockCoreDataManager: CoreDataManaging {
   
    
    var notes: [Note] = []
    var addNewNoteCalled = false
    var updateNoteCalled = false
    var addNewNoteParameters: (title: String, note: String, isCompleted: Bool, id: UUID?)?
    var updateNoteParameters: (id: UUID, title: String, note: String, date: Date)?
    
    func fetchAllNotes(completion: @escaping ([ToDoList.Note]) -> Void) {

    }
    
    func addNewNote(title: String, note: String, isCompleted: Bool, id: UUID?) {
        addNewNoteCalled = true
        addNewNoteParameters = (title, note, isCompleted, id)
    }
    
    func toggleNoteCompletion(withId id: UUID) {

    }
    
    func deleteNote(withId id: UUID) {

    }
    
    func updateNote(id: UUID, title: String, note: String, date: Date) {
        updateNoteCalled = true
        updateNoteParameters = (id, title, note, date)
    }
    
    func saveContext() {

    }
}

class MockTaskDetailsDisplayLogic: TaskDetailsDisplayLogic {
    var displayPrefillCalled = false
    var displayPrefillViewModel: TaskDetailsViewModel?
    
    func display(prefill: TaskDetailsViewModel) {
        displayPrefillCalled = true
        displayPrefillViewModel = prefill
    }
}

class MockTaskDetailsRoutingLogic: TaskDetailsRoutingLogic {
    var closeCalled = false
    
    func close() {
        closeCalled = true
    }
}

class MockTaskDetailsBusinessLogic: TaskDetailsBusinessLogic {
    var saveTaskCalled = false
    var updateTaskCalled = false
    var saveTaskParameters: (title: String, note: String, date: Date, isCompleted: Bool)?
    var updateTaskParameters: (id: UUID, title: String, note: String, date: Date, isCompleted: Bool)?
    
    func saveTask(title: String, note: String, date: Date, isCompleted: Bool) {
        saveTaskCalled = true
        saveTaskParameters = (title, note, date, isCompleted)
    }
    
    func updateTask(id: UUID, title: String, note: String, date: Date, isCompleted: Bool) {
        updateTaskCalled = true
        updateTaskParameters = (id, title, note, date, isCompleted)
    }
}
