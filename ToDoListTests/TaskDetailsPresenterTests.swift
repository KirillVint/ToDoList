//
//  TaskDetailsPresenterTests.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 25.09.2025.
//

import XCTest
import UIKit
@testable import ToDoList

final class TaskDetailsPresenterTests: XCTestCase {
    var presenter: TaskDetailPresenter!
    var mockInteractor: MockTaskDetailsBusinessLogic!
    var mockRouter: MockTaskDetailsRoutingLogic!
    var mockViewController: MockTaskDetailsDisplayLogic!
    
    override func setUp() {
        super.setUp()
        mockInteractor = MockTaskDetailsBusinessLogic()
        mockRouter = MockTaskDetailsRoutingLogic()
        mockViewController = MockTaskDetailsDisplayLogic()
        
        presenter = TaskDetailPresenter(interactor: mockInteractor, router: mockRouter)
        presenter.viewController = mockViewController
    }
    
    override func tearDown() {
        presenter = nil
        mockInteractor = nil
        mockRouter = nil
        mockViewController = nil
        super.tearDown()
    }
    
    // MARK: - onSaveTapped Tests
    
    func testOnSaveTapped_WithValidTitle_CallsInteractorSaveTask() {
        let title = "Valid Title"
        let note = "Some note"
        let id: UUID? = nil
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertTrue(mockInteractor.saveTaskCalled, "Should call saveTask on interactor")
        XCTAssertFalse(mockInteractor.updateTaskCalled, "Should not call updateTask")
    }
    
    func testOnSaveTapped_WithValidTitleAndId_CallsInteractorUpdateTask() {
        let title = "Valid Title"
        let note = "Some note"
        let id = UUID()
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertTrue(mockInteractor.updateTaskCalled, "Should call updateTask on interactor")
        XCTAssertFalse(mockInteractor.saveTaskCalled, "Should not call saveTask")
    }
    
    func testOnSaveTapped_TrimsWhitespaceFromTitle() {
        let title = "  Valid Title  "
        let note = "Some note"
        let id: UUID? = nil
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertEqual(mockInteractor.saveTaskParameters?.title, "Valid Title")
    }
    
    func testOnSaveTapped_WithEmptyTitle_DoesNotCallInteractor() {
        let title = ""
        let note = "Some note"
        let id: UUID? = nil
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertFalse(mockInteractor.saveTaskCalled, "Should not call saveTask with empty title")
        XCTAssertFalse(mockInteractor.updateTaskCalled, "Should not call updateTask with empty title")
    }
    
    func testOnSaveTapped_WithWhitespaceOnlyTitle_DoesNotCallInteractor() {
        let title = "   "
        let note = "Some note"
        let id: UUID? = nil
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertFalse(mockInteractor.saveTaskCalled, "Should not call saveTask with whitespace-only title")
        XCTAssertFalse(mockInteractor.updateTaskCalled, "Should not call updateTask with whitespace-only title")
    }
    
    func testOnSaveTapped_SetsCorrectDefaultValues() {
        let title = "Valid Title"
        let note = "Some note"
        let id: UUID? = nil
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertEqual(mockInteractor.saveTaskParameters?.note, note)
        XCTAssertEqual(mockInteractor.saveTaskParameters?.isCompleted, false)
        XCTAssertNotNil(mockInteractor.saveTaskParameters?.date)
    }
    
    func testOnSaveTapped_WithId_SetsCorrectDefaultValues() {
        let title = "Valid Title"
        let note = "Some note"
        let id = UUID()
        
        presenter.onSaveTapped(title: title, note: note, id: id)
        
        XCTAssertEqual(mockInteractor.updateTaskParameters?.id, id)
        XCTAssertEqual(mockInteractor.updateTaskParameters?.title, title)
        XCTAssertEqual(mockInteractor.updateTaskParameters?.note, note)
        XCTAssertEqual(mockInteractor.updateTaskParameters?.isCompleted, false)
        XCTAssertNotNil(mockInteractor.updateTaskParameters?.date)
    }
    
    // MARK: - presentPrefill Tests
    
    func testPresentPrefill_WithValidData_CallsViewControllerDisplay() {
        let testDate = Date()
        let data = TaskDetailsData(
            id: UUID(),
            title: "Test Title",
            note: "Test Note",
            date: testDate,
            isCompleted: false
        )
        
        presenter.presentPrefill(data)
        
        XCTAssertTrue(mockViewController.displayPrefillCalled, "Should call display on view controller")
        XCTAssertNotNil(mockViewController.displayPrefillViewModel)
    }
    
    func testPresentPrefill_WithValidData_SetsCorrectViewModel() {
        let testDate = Date()
        let data = TaskDetailsData(
            id: UUID(),
            title: "Test Title",
            note: "Test Note",
            date: testDate,
            isCompleted: false
        )
        
        presenter.presentPrefill(data)
        
        let viewModel = mockViewController.displayPrefillViewModel
        XCTAssertEqual(viewModel?.title, "Test Title")
        XCTAssertEqual(viewModel?.note, "Test Note")
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        let expectedDateText = formatter.string(from: testDate)
        XCTAssertEqual(viewModel?.dateText, expectedDateText)
    }
    
    func testPresentPrefill_WithNilData_UsesDefaultValues() {
        let data: TaskDetailsData? = nil
        
        presenter.presentPrefill(data)
        
        XCTAssertTrue(mockViewController.displayPrefillCalled, "Should call display on view controller")
        
        let viewModel = mockViewController.displayPrefillViewModel
        XCTAssertEqual(viewModel?.title, "")
        XCTAssertEqual(viewModel?.note, "")
        XCTAssertNotNil(viewModel?.dateText)
    }
    
    func testPresentPrefill_DateFormatter_FormatsCorrectly() {
        let testDate = Date(timeIntervalSince1970: 1609459200)
        let data = TaskDetailsData(
            id: nil,
            title: "Test",
            note: "Test",
            date: testDate,
            isCompleted: false
        )
        
        presenter.presentPrefill(data)
        
        let viewModel = mockViewController.displayPrefillViewModel
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        let expectedDateText = formatter.string(from: testDate)
        XCTAssertEqual(viewModel?.dateText, expectedDateText)
    }
}
