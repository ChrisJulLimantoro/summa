//
//  AccountRepository.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

import Foundation

protocol AccountRepository {
    func getAll() async throws -> [Account]
    func get(_ id: UUID) async throws -> Account?
    func create(_ account: Account) async throws
    func update(_ account: Account) async throws
    func delete(_ id: UUID) async throws
}
