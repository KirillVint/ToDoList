//
//  ToDoModel.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

struct Todo: Decodable {
    let id: Int
    let todo: String
    let completed: Bool
    let userId: Int
}

struct TodoResponse: Decodable {
    let todos: [Todo]
}
