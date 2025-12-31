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
        performRequest(
            path: "account-holder",
            additionalHeaders: [:],
            method: .get,
            type: AccountHolderDto.self,
            completion: completion
        )
    }
    
    public func fetchIndividual(completion: @escaping (Result<IndividualDto, ApiErrors>) -> Void) {
        performRequest(
            path: "account-holder/individual",
            additionalHeaders: [:],
            method: .get,
            type: IndividualDto.self,
            completion: completion
        )
    }
    
    public func fetchAccounts(completion: @escaping (Result<AccountsResponseDto, ApiErrors>) -> Void) {
        performRequest(
            path: "accounts",
            additionalHeaders: [:],
            method: .get,
            type: AccountsResponseDto.self,
            completion: completion
        )
    }
    
    public func fetchFeed(
        accountUid: String,
        categoryUid: String,
        changesSince: String,
        completion: @escaping (Result<FeedResponseDto, ApiErrors>) -> Void
    ) {
        performRequest(
            path: "feed/account/\(accountUid)/category/\(categoryUid)?changesSince=\(changesSince)",
            additionalHeaders: [:],
            method: .get,
            type: FeedResponseDto.self,
            completion: completion,
        )
    }
    
    func performRequest<T: Codable>(
        path: String,
        additionalHeaders: [String : String]?,
        method: HTTPMethod,
        type: T.Type,
        completion: @escaping (Result<T, ApiErrors>) -> Void
    ) {
        let url = baseURL.appendingPathComponent(path)
        var headers: HTTPHeaders = ["Authorization": authorisationHeader]
        
        additionalHeaders?.forEach { key, value in
            headers[key] = value
        }
        
        networkClient.request(
            url: url,
            headers: headers,
            method: method,
            type: type.self,
            completion: { result in
                switch result {
                    case .success(let response):
                        Logger.statistics.info("Data fetched successfully for path: \(path)")
                        completion(.success(response))
                    case .failure(let error):
                        Logger.statistics.error("Failed to fetch data for path \(path): \(error)")
                        completion(.failure(error))
                }
            }
        )
    }
}
