//
//  HomeRepository.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 28/12/2025.
//

import Foundation
import OSLog
import RealmSwift

import Core

final class HomeRepository: HomeRepositoryProtocol {
    private let apiService: StarlingBankApiServiceProtocol
    private let persistenceStore: PersistenceStoreProtocol
    private let isoDateFormatter: ISO8601DateFormatter
    
    init(apiService: StarlingBankApiServiceProtocol, persistenceStore: PersistenceStoreProtocol) {
        self.apiService = apiService
        self.persistenceStore = persistenceStore
        self.isoDateFormatter = ISO8601DateFormatter()
        self.isoDateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    }
    
    func fetchAccountHolder() async throws -> AccountHolder {
        do {
            // Check if the database has anything saved already.
            let dbResult = try persistenceStore.fetch(RealmAccountHolder.self, filter: nil)
            
            if dbResult.isEmpty {
                // If the result is empty, we need to fetch the data we need.
                let calendar = Calendar.current
                let date = Date()
                
                
                let individualDto = try await apiService.fetchIndividual()
                let accountHolderDto = try await apiService.fetchAccountHolder()
                guard let accountDto = try await apiService.fetchAccounts().accounts.first else {
                    throw RepositoryErrors.missingAccountInformationError
                }
                let feedResponseDto = try await apiService.fetchSettledTransactionsBetween(
                    accountUid: accountDto.accountUid,
                    minDate: isoDateFormatter.string(from: calendar.date(byAdding: .day, value: -7, to: date) ?? date),
                    maxDate: isoDateFormatter.string(from: calendar.date(byAdding: .day, value: 0, to: date) ?? date)
                )
                let balanceDto = try await apiService.fetchBalance(accountUid: accountDto.accountUid)
                
                let domain = try AccountHolderMapper.toDomain(
                    accountHolderDto: accountHolderDto,
                    individualDto: individualDto,
                    accountDto: accountDto,
                    feedResponseDto: feedResponseDto,
                    balanceDto: balanceDto,
                    savingsGoalDto: nil,
                )
                
                // Once fetched and mapped to our Domain model, also map it to a persistence object and save it
                try persistenceStore.save(try AccountHolderMapper.toPersistence(object: domain))
                
                return domain
            } else {
                // Check if we have a valid first result
                guard let object = dbResult.first else {
                    throw RepositoryErrors.missingAccountInformationError
                }
                
                return try AccountHolderMapper.toDomain(object: object)
            }
        } catch let error {
            throw mapToRepositoryErrors(error)
        }
    }
    
    func fetchSettledTransactionsBetween(minDate: Date, maxDate: Date) async throws -> [FeedItem] {
        do {
            // Get the account holder from persistence.
            guard let accountUid = try persistenceStore.fetch(RealmAccountHolder.self, filter: nil).first?.account?.uuid.uuidString else {
                throw RepositoryErrors.missingAccountInformationError
            }
            
            // Now fetch all settled transactions in the given min and max dates provided.
            let feedResponseDto = try await apiService.fetchSettledTransactionsBetween(
                accountUid: accountUid,
                minDate: minDate.ISO8601Format(),
                maxDate: maxDate.ISO8601Format()
            )
            
            // Map the dtos to their domain models
            let domain = try FeedItemMapper.toDomain(from: feedResponseDto.feedItems)
            
            // delete all feed items currently saved in the database and re-save the new ones.
            try persistenceStore.deleteAll(RealmFeedItem.self)
            let _ = try domain.map { item in
                try persistenceStore.save(FeedItemMapper.toPersistenceStore(from: item))
            }
            
            return domain
        } catch let error {
            throw mapToRepositoryErrors(error)
        }
    }
    
    public func fetchSavingsGoal() async throws -> SavingsGoal {
        do {
            // Check in the database to see if there is already a savings goal saved.
            let dbResult = try persistenceStore.fetch(RealmSavingsGoal.self, filter: nil)
            
            if dbResult.isEmpty {
                // If the result is empty, attempt to query the API to see if there anything
                // created.
                let psoAccountHolder = try persistenceStore.fetch(RealmAccountHolder.self, filter: nil)
                
                let accountUid = try fetchAccountUid().uuidString
                
                let savingsGoalResponseDto = try await apiService.fetchSavingsGoals(accountUid: accountUid)
                
                if savingsGoalResponseDto.savingsGoalList.isEmpty {
                    // Throw missing account information error to let the caller know that a savings space needs to be
                    // created.
                    throw RepositoryErrors.missingAccountInformationError
                } else {
                    return try {
                        if let dto = savingsGoalResponseDto.savingsGoalList.first {
                            return try SavingsGoalMapper.toDomain(from: dto)
                        } else {
                            throw RepositoryErrors.parsingError
                        }
                    }()
                }
            } else {
                // Check if we have a valid first result
                guard let object = dbResult.first else {
                    throw RepositoryErrors.missingAccountInformationError
                }
                
                return try SavingsGoalMapper.toDomain(from: object)
            }
        } catch let error {
            throw mapToRepositoryErrors(error)
        }
    }
    
    public func createSavingsGoal() async throws -> SavingsGoal {
        do {
            // Grab the account uid from the database.
            let accountUid = try fetchAccountUid().uuidString
            
             // TODO: The following could be improved on by allowing the user to customise things like the space name and so on.
            let response = try await apiService.createSavingsGoal(
                accountUid: accountUid,
                using: CreateSavingsGoalRequestDto(
                    name: "My Savings Space",
                    currency: CurrencyType.GBP.toString(),
                )
            )
            
            if response.success {
                var savingsGoalDto: SavingsGoalDto?
                
                repeat {
                    savingsGoalDto = try await apiService.fetchSavingsGoal(
                        accountUid: accountUid,
                        savingsGoalUid: response.savingsGoalUid
                    )
                } while(savingsGoalDto == nil)
                
                return try {
                    if let dto = savingsGoalDto {
                        return try SavingsGoalMapper.toDomain(from: dto)
                    } else {
                        throw RepositoryErrors.parsingError
                    }
                }()
            } else {
                throw RepositoryErrors.badRequestError
            }
        } catch let error {
            throw mapToRepositoryErrors(error)
        }
    }
    
    public func sendToSavingsGoal(amount: CurrencyAndAmount) async throws -> Bool {
        do {
            let accountUid = try fetchAccountUid().uuidString
            
            let savingsGoalUid = try await fetchSavingsGoal().savingsGoalUid.uuidString
            
            let request = TopUpRequestDto(
                amount: CurrencyAndAmountDto(
                    currency: amount.currency.toString(),
                    minorUnits: amount.minorUnits,
                ),
                reference: "Top up savings goal",
            )
            
            return try await apiService.sendToSavingsGoal(
                accountUid: accountUid,
                savingsGoalUid: savingsGoalUid,
                transferUid: UUID().uuidString,
                using: request
            ).success
        } catch let error {
            throw mapToRepositoryErrors(error)
        }
    }
    
// MARK: - Helper functions
    
    private func mapToRepositoryErrors(_ error: Error) -> RepositoryErrors {
        if let mappedError = error as? PersistenceError {
            switch mappedError {
                case .threadMismatch, .unknownError(_):
                    return .internalError
                case .migrationRequired, .writeError, .fetchError:
                    return .parsingError
            }
        }
        
        if let mappedError = error as? ApiErrors {
            switch mappedError {
                case .badRequest:
                    return .badRequestError
                case .unauthorised, .forbidden:
                    return .invalidAccessTokenError
                case .notFound, .tooManyRequests:
                    return .missingAccountInformationError
                case .internalServerError, .invalidUrl, .networkError, .unknownStatusCode:
                    return .internalError
            }
        }
        
        if let mappedError = error as? RepositoryErrors {
            return mappedError
        }
        
        if let _ = error as? MappingErrors {
            return .parsingError
        }
        
        return .internalError
    }
    
    private func fetchAccountUid() throws -> UUID {
        return try {
           if let psoAccountHolder = try persistenceStore.fetch(RealmAccountHolder.self, filter: nil).first {
               return try AccountHolderMapper.toDomain(object: psoAccountHolder).account.accountUid
           } else {
               throw RepositoryErrors.parsingError
           }
       }()
    }
}
