//
//  AddTransactionUseCase.swift
//  Summa
//
//  Created by Christopher Julius on 11/10/25.
//

protocol AddTransactionUseCase {
    func execute(transaction: Transaction) async throws
}

final class AddTransactionUseCaseImpl: AddTransactionUseCase {
    private let repository: TransactionRepository
    
    init(repository: TransactionRepository) {
        self.repository = repository
    }
    
    func execute(transaction: Transaction) async throws {
        try await repository.create(transaction)
    }
}
