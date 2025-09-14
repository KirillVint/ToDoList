//
//  NetworkError.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

enum NetworkError: Error {
    case invalidURL
    case decodingFailed
    case noData
    case networkError
}
