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
    
    init(apiService: StarlingBankApiServiceProtocol, persistenceStore: PersistenceStoreProtocol) {
        self.apiService = apiService
        self.persistenceStore = persistenceStore
    }
    
    func fetchAccountHolder(completion: @escaping (Result<AccountHolder, any Error>) -> Void) async {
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
                
                let domain = try AccountHolderMapper.toDomain(
                    accountHolderDto: accountHolderDto,
                    individualDto: individualDto,
                )
                
                let persistence = AccountHolderMapper.toPersistence(object: domain)
                
                _ = try? persistenceStore.save(persistence)
                
                completion(.success(domain))
            } else {
                let domain = try AccountHolderMapper.toDomain(object: dbResult.first!)
                completion(.success(domain))
            }
        } catch let error as PersistenceError {
            Logger.statistics.error("Error found: \(error)")
            completion(.failure(error))
        } catch let error as ApiErrors {
            Logger.statistics.error("Error found: \(error)")
            completion(.failure(error))
        } catch let error as MappingErrors {
            Logger.statistics.error("Error found: \(error)")
            completion(.failure(error))
        } catch {
            Logger.statistics.error("Unhandled error found: \(error)")
            completion(.failure(error))
        }
    }
}
