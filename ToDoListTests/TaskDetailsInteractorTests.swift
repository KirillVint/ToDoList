//
//  TaskDetailsInteractorTests.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 25.09.2025.
//

import XCTest
import UIKit
@testable import ToDoList

final class TaskDetailsInteractorTests: XCTestCase {
    var interactor: TaskDetailsInteractor!
    var mockCoreDataManager: MockCoreDataManager!
    
    override func setUp() {
        super.setUp()
        mockCoreDataManager = MockCoreDataManager()
        interactor = TaskDetailsInteractor(coreDataManager: mockCoreDataManager)
    }
    
    override func tearDown() {
        interactor = nil
        mockCoreDataManager = nil
        super.tearDown()
    }
    
    // MARK: - saveTask Tests
    
    func testSaveTask_CallsCoreDataManagerAddNewNote() {
        let title = "Test Title"
        let note = "Test Note"
        let date = Date()
        let isCompleted = false
        
        interactor.saveTask(title: title, note: note, date: date, isCompleted: isCompleted)
        
        XCTAssertTrue(mockCoreDataManager.addNewNoteCalled, "Should call addNewNote on CoreDataManager")
        XCTAssertFalse(mockCoreDataManager.updateNoteCalled, "Should not call updateNote")
    }
    
    func testSaveTask_PassesCorrectParameters() {
        let title = "Test Title"
        let note = "Test Note"
        let date = Date()
        let isCompleted = true
        
        interactor.saveTask(title: title, note: note, date: date, isCompleted: isCompleted)
        
        XCTAssertEqual(mockCoreDataManager.addNewNoteParameters?.title, title)
        XCTAssertEqual(mockCoreDataManager.addNewNoteParameters?.note, note)
        XCTAssertEqual(mockCoreDataManager.addNewNoteParameters?.isCompleted, isCompleted)
        XCTAssertNotNil(mockCoreDataManager.addNewNoteParameters?.id)
    }
    
    func testSaveTask_GeneratesNewUUID() {
        let title = "Test Title"
        let note = "Test Note"
        let date = Date()
        let isCompleted = false
        
        interactor.saveTask(title: title, note: note, date: date, isCompleted: isCompleted)
        
        XCTAssertNotNil(mockCoreDataManager.addNewNoteParameters?.id)
    }
    
    // MARK: - updateTask Tests
    
    func testUpdateTask_CallsCoreDataManagerUpdateNote() {
        let id = UUID()
        let title = "Updated Title"
        let note = "Updated Note"
        let date = Date()
        let isCompleted = true
        
        interactor.updateTask(id: id, title: title, note: note, date: date, isCompleted: isCompleted)
        
        XCTAssertTrue(mockCoreDataManager.updateNoteCalled, "Should call updateNote on CoreDataManager")
        XCTAssertFalse(mockCoreDataManager.addNewNoteCalled, "Should not call addNewNote")
    }
    
    func testUpdateTask_PassesCorrectParameters() {
        let id = UUID()
        let title = "Updated Title"
        let note = "Updated Note"
        let date = Date()
        let isCompleted = true
        
        interactor.updateTask(id: id, title: title, note: note, date: date, isCompleted: isCompleted)
        
        XCTAssertEqual(mockCoreDataManager.updateNoteParameters?.id, id)
        XCTAssertEqual(mockCoreDataManager.updateNoteParameters?.title, title)
        XCTAssertEqual(mockCoreDataManager.updateNoteParameters?.note, note)
        XCTAssertEqual(mockCoreDataManager.updateNoteParameters?.date, date)
    }
}
