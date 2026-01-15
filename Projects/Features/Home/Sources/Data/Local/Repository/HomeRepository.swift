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
    
    func fetchAccountHolder(completion: @escaping (Result<AccountHolder, RepositoryErrors>) -> Void) async {
        do {
            let dbResult = try persistenceStore.fetch(RealmAccountHolder.self, filter: nil)
            
            if dbResult.isEmpty {
                let individualDto = try await withCheckedThrowingContinuation { continuation in
                    apiService.fetchIndividual { result in
                        switch result {
                            case .success(let dto):
                                continuation.resume(returning: dto)
                            case .failure(let error):
                                continuation.resume(throwing: error)
                        }
                    }
                }
                
                let accountHolderDto = try await withCheckedThrowingContinuation { continuation in
                    apiService.fetchAccountHolder { result in
                        switch result {
                            case .success(let dto):
                                continuation.resume(returning: dto)
                            case .failure(let error):
                                continuation.resume(throwing: error)
                        }
                    }
                }
                
                let accountDto: AccountDto = try await withCheckedThrowingContinuation { continuation in
                    apiService.fetchAccounts { result in
                        switch result {
                            case .success(let dtos):
                                if let account = dtos.accounts.first {
                                    continuation.resume(returning: account)
                                } else {
                                    continuation.resume(throwing: RepositoryErrors.missingAccountInformationError)
                                }
                            case .failure(let error):
                                continuation.resume(throwing: error)
                        }
                    }
                }
                
                let currentDate = Calendar.current.date(byAdding: .dayOfYear, value: 0, to: Date()) ?? Date()
                let oneWeekAgo = Calendar.current.date(byAdding: .dayOfYear, value: -7, to: currentDate) ?? Date()
                
                let feedResponseDto = await withCheckedContinuation { continuation in
                    apiService.fetchSettledTransactionsBetween(
                        accountUid: accountDto.accountUid,
                        minDate: isoDateFormatter.string(from: oneWeekAgo),
                        maxDate: isoDateFormatter.string(from: currentDate)
                    ) { result in
                        switch result {
                            case .success(let dto):
                                continuation.resume(returning: dto)
                            case .failure(_):
                                continuation.resume(returning: FeedResponseDto(feedItems: []))
                        }
                    }
                }
                
                let balanceDto = try await withCheckedThrowingContinuation { continuation in
                    apiService.fetchBalance(accountUid: accountDto.accountUid) { result in
                        switch result {
                            case .success(let dto):
                                continuation.resume(returning: dto)
                            case .failure(let error):
                                continuation.resume(throwing: error)
                        }
                    }
                }
                
                let domain = try AccountHolderMapper.toDomain(
                    accountHolderDto: accountHolderDto,
                    individualDto: individualDto,
                    accountDto: accountDto,
                    feedResponseDto: feedResponseDto,
                    balanceDto: balanceDto,
                )
                
                let persistence = try AccountHolderMapper.toPersistence(object: domain)
                
                _ = try? persistenceStore.save(persistence)
                
                completion(.success(domain))
            } else {
                let domain = try AccountHolderMapper.toDomain(object: dbResult.first!)
                completion(.success(domain))
            }
        } catch let error as PersistenceError {
            Logger.statistics.error("Error found: \(error)")
            switch error {
                case PersistenceError.threadMismatch, PersistenceError.unknownError(_):
                    completion(.failure(RepositoryErrors.internalError))
                case PersistenceError.migrationRequired, PersistenceError.writeError, PersistenceError.fetchError:
                    completion(.failure(RepositoryErrors.parsingError))
            }
        } catch let error as ApiErrors {
            Logger.statistics.error("Error found: \(error)")
            switch error {
                case ApiErrors.unauthorised, ApiErrors.forbidden:
                    completion(.failure(RepositoryErrors.invalidAccessTokenError))
                case ApiErrors.notFound, ApiErrors.tooManyRequests:
                    completion(.failure(RepositoryErrors.missingAccountInformationError))
                case ApiErrors.internalServerError, ApiErrors.unknownStatusCode(_),
                    ApiErrors.networkError(_), ApiErrors.invalidUrl:
                    completion(.failure(RepositoryErrors.internalError))
            }
        } catch let error as MappingErrors {
            Logger.statistics.error("Error found: \(error)")
            completion(.failure(RepositoryErrors.parsingError))
        } catch {
            Logger.statistics.error("Unhandled error found: \(error)")
            completion(.failure(RepositoryErrors.internalError))
        }
    }
    
    func fetchSettledTransactionsBetween(minDate: Date, maxDate: Date, completion: @escaping (Result<[FeedItem], RepositoryErrors>) -> Void) async {
        do {
            let accountHolder = try persistenceStore.fetch(RealmAccountHolder.self, filter: nil).first
            
            let feedResponseDto = await withCheckedContinuation { continuation in
                apiService.fetchSettledTransactionsBetween(
                    accountUid: accountHolder?.account?.uuid.uuidString ?? "",
                    minDate: minDate.ISO8601Format(),
                    maxDate: maxDate.ISO8601Format(),
                ) { result in
                    switch result {
                        case .success(let dto):
                            continuation.resume(returning: dto)
                        case .failure(_):
                            continuation.resume(returning: FeedResponseDto(feedItems: []))
                    }
                }
            }
            
            let feedItems = try FeedItemMapper.toDomain(from: feedResponseDto.feedItems)
            
            // Delete all transactions in database currently and replace with the newly fetched transactions (if present).
            Task {
                try persistenceStore.deleteAll(RealmFeedItem.self)
                
                let _ = try feedItems.map { item in
                    try persistenceStore.save(FeedItemMapper.toPersistenceStore(from: item))
                }
            }
            
            completion(.success(feedItems))
        } catch let error as PersistenceError {
            Logger.statistics.error("Error found: \(error)")
            switch error {
                case PersistenceError.threadMismatch, PersistenceError.unknownError(_):
                    completion(.failure(RepositoryErrors.internalError))
                case PersistenceError.migrationRequired, PersistenceError.writeError, PersistenceError.fetchError:
                    completion(.failure(RepositoryErrors.parsingError))
            }
        } catch let error as ApiErrors {
            Logger.statistics.error("Error found: \(error)")
            switch error {
                case ApiErrors.unauthorised, ApiErrors.forbidden:
                    completion(.failure(RepositoryErrors.invalidAccessTokenError))
                case ApiErrors.notFound, ApiErrors.tooManyRequests:
                    completion(.failure(RepositoryErrors.missingAccountInformationError))
                case ApiErrors.internalServerError, ApiErrors.unknownStatusCode(_),
                    ApiErrors.networkError(_), ApiErrors.invalidUrl:
                    completion(.failure(RepositoryErrors.internalError))
            }
        } catch let error as MappingErrors {
            Logger.statistics.error("Error found: \(error)")
            completion(.failure(RepositoryErrors.parsingError))
        } catch {
            Logger.statistics.error("Unhandled error found: \(error)")
            completion(.failure(RepositoryErrors.internalError))
        }
    }
}
