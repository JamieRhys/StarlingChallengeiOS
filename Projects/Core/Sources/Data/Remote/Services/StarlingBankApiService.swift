//
//  StarlingBankApiService.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 19/12/2025.
//

import Alamofire
import Foundation
import OSLog

/// The concrete implementation of `StarlingBankApiServiceProtocol` and backed by a generic
/// `NetworkClientProtocol`.
///
/// This class is responsible for constructing Starling Bank API specific API requests, including endpoints and
/// headers while delegating the network execution to the `NetworkClientProtocol`.
public final class StarlingBankApiService: StarlingBankApiServiceProtocol {
    private let baseURL: URL
    private let authorisationHeader: String
    private let networkClient: NetworkClientProtocol
    
    public init(networkClient: NetworkClientProtocol) {
        self.baseURL = StarlingBankApiKeys.baseUrl
        self.authorisationHeader = "Bearer \(StarlingBankApiKeys.accessToken)"
        self.networkClient = networkClient
    }
    
    public func fetchAccountHolder(completion: @escaping (Result<AccountHolderDto, ApiErrors>) -> Void) {
        networkClient.request(
            url: baseURL.appendingPathComponent("account-holder"),
            headers: ["Authorization" : authorisationHeader],
            method: .get,
            type: AccountHolderDto.self,
            completion: { result in
                switch result {
                    case .success(let accountHolderDto):
                        Logger.statistics.info("Individual data fetched successfully.")
                        completion(.success(accountHolderDto))
                    case .failure(let error):
                        Logger.statistics.error("Failed to fetch individual: \(error)")
                        completion(.failure(error))
                }
            },
        )
    }
    
    public func fetchIndividual(completion: @escaping (Result<IndividualDto, ApiErrors>) -> Void) {
        networkClient.request(
            url: baseURL.appendingPathComponent("account-holder/individual"),
            headers: ["Authorization" : authorisationHeader],
            method: .get,
            type: IndividualDto.self,
            completion: { result in
                switch result {
                    case .success(let individualDto):
                        Logger.statistics.info("Individual data fetched successfully.")
                        completion(.success(individualDto))
                    case .failure(let error):
                        Logger.statistics.error("Failed to fetch individual: \(error)")
                        completion(.failure(error))
                }
            },
        )
    }
    
    public func fetchAccounts(completion: @escaping (Result<AccountsResponseDto, ApiErrors>) -> Void) {
        networkClient.request(
            url: baseURL.appendingPathComponent("accounts"),
            headers: ["Authorization" : authorisationHeader],
            method: .get,
            type: AccountsResponseDto.self,
            completion: { result in
                switch result {
                    case .success(let accountsResponseDto):
                        Logger.statistics.info("Accounts data fetched successfully.")
                        completion(.success(accountsResponseDto))
                    case .failure(let error):
                        Logger.statistics.error("Failed to fetch account data: \(error)")
                        completion(.failure(error))
                }
            }
        )
    }
}
