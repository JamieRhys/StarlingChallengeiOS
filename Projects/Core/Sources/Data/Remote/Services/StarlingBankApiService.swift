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
    
    public func fetchAccountHolder() async throws -> AccountHolderDto {
        return try await performRequest(
            path: "account-holder",
            method: .get,
            type: AccountHolderDto.self,
        )
    }
    
    public func fetchIndividual() async throws -> IndividualDto {
        return try await performRequest(
            path: "account-holder/individual",
            method: .get,
            type: IndividualDto.self,
        )
    }
    
    public func fetchAccounts() async throws -> AccountsResponseDto {
        return try await performRequest(
            path: "accounts",
            method: .get,
            type: AccountsResponseDto.self,
        )
    }
    
    public func fetchFeed(accountUid: String, categoryUid: String, changesSince: String) async throws -> FeedResponseDto {
        return try await performRequest(
            path: "feed/account/\(accountUid)/category/\(categoryUid)",
            queryItems: [URLQueryItem(name: "changesSince", value: changesSince)],
            method: .get,
            type: FeedResponseDto.self,
        )
    }
    
    public func fetchSettledTransactionsBetween(accountUid: String, minDate: String, maxDate: String) async throws -> FeedResponseDto {
        return try await performRequest(
            path: "feed/account/\(accountUid)/settled-transactions-between",
            queryItems: [
                URLQueryItem(name: "minTransactionTimestamp", value: minDate),
                URLQueryItem(name: "maxTransactionTimestamp", value: maxDate)
            ],
            method: .get,
            type: FeedResponseDto.self
        )
    }
    
    public func fetchBalance(accountUid: String) async throws -> BalanceDto {
        return try await performRequest(
            path: "accounts/\(accountUid)/balance",
            method: .get,
            type: BalanceDto.self
        )
    }
    
    // MARK: - Perform Request Utility
    
    func performRequest<T: Codable>(
        path: String,
        queryItems: [URLQueryItem]? = nil,
        additionalHeaders: [String : String]? = nil,
        method: HTTPMethod,
        type: T.Type,
    ) async throws -> T {
        var components = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false)
        
        if let queryItems = queryItems { components?.queryItems = queryItems }
        
        guard let finalUrl = components?.url else {
            throw ApiErrors.invalidUrl
        }
        
        var headers: HTTPHeaders = ["Authorization": authorisationHeader]
        additionalHeaders?.forEach { key, value in headers[key] = value }
        
        return try await networkClient.request(
            url: finalUrl,
            headers: headers,
            method: method,
            type: type.self
        )
    }
}
