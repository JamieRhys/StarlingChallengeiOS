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
    
// MARK: - Account Holder Requests
    
    public func fetchAccountHolder() async throws -> AccountHolderDto {
        return try await performRequest(
            path: "account-holder",
            method: .get,
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
            type: AccountHolderDto.self,
        )
    }
    
    public func fetchIndividual() async throws -> IndividualDto {
        return try await performRequest(
            path: "account-holder/individual",
            method: .get,
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
            type: IndividualDto.self,
        )
    }
    
    public func fetchAccounts() async throws -> AccountsResponseDto {
        return try await performRequest(
            path: "accounts",
            method: .get,
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
            type: AccountsResponseDto.self,
        )
    }
    
    public func fetchFeed(accountUid: String, categoryUid: String, changesSince: String) async throws -> FeedResponseDto {
        return try await performRequest(
            path: "feed/account/\(accountUid)/category/\(categoryUid)",
            queryItems: [URLQueryItem(name: "changesSince", value: changesSince)],
            method: .get,
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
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
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
            type: FeedResponseDto.self,
        )
    }
    
    public func fetchBalance(accountUid: String) async throws -> BalanceDto {
        return try await performRequest(
            path: "accounts/\(accountUid)/balance",
            method: .get,
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
            type: BalanceDto.self,
        )
    }
    
// MARK: - Savings Goal Requests
    
    public func fetchSavingsGoals(accountUid: String) async throws -> SavingsGoalResponseDto {
        return try await performRequest(
            path: "account/\(accountUid)/savings-goals",
            method: .get,
            parameters: nil as String?, // Explicitly tell the compiler R is a String? to satisfy the Encodable type.
            type: SavingsGoalResponseDto.self,
        )
    }
    
    public func fetchSavingsGoal(accountUid: String, savingsGoalUid: String) async throws -> SavingsGoalDto {
        return try await performRequest(
            path: "account/\(accountUid)/savings-goals/\(savingsGoalUid)",
            method: .get,
            parameters: nil as String?,
            type: SavingsGoalDto.self,
        )
    }
    
    public func createSavingsGoal(accountUid: String, using request: CreateSavingsGoalRequestDto) async throws -> UpdateSavingsGoalResponseDto {
        return try await performRequest(
            path: "account/\(accountUid)/savings-goals",
            method: .put,
            parameters: request,
            type: UpdateSavingsGoalResponseDto.self,
        )
    }
    
    public func sendToSavingsGoal(
        accountUid: String,
        savingsGoalUid: String,
        transferUid: String,
        using request: CurrencyAndAmountDto
    ) async throws -> SavingsGoalTransferResponseDto {
        return try await performRequest(
            path: "account/\(accountUid)/savings-goals/\(savingsGoalUid)/add-money/\(transferUid)",
            method: .put,
            parameters: request,
            type: SavingsGoalTransferResponseDto.self,
        )
    }
    
// MARK: - Perform Request Utility
    
    func performRequest<T: Codable, R: Encodable>(
        path: String,
        queryItems: [URLQueryItem]? = nil,
        additionalHeaders: [String : String]? = nil,
        method: HTTPMethod,
        parameters: R? = nil,
        encoder: ParameterEncoder? = nil,
        type: T.Type,
    ) async throws -> T {
        var components = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false)
        
        if let queryItems = queryItems { components?.queryItems = queryItems }
        
        guard let finalUrl = components?.url else {
            throw ApiErrors.invalidUrl
        }
        
        var headers: HTTPHeaders = ["Authorization": authorisationHeader]
        additionalHeaders?.forEach { key, value in headers[key] = value }
        
        // As we are now dealing with both GET and PUT requests, we need to select
        // the correct encoder. If none are provided, automatically select the appropriate
        // one
        let selectedEncoder: ParameterEncoder
            if let providedEncoder = encoder {
                selectedEncoder = providedEncoder
            } else {
                selectedEncoder = (method == .get) ? URLEncodedFormParameterEncoder.default : JSONParameterEncoder.default
            }
        
        return try await networkClient.request(
            url: finalUrl,
            headers: headers,
            method: method,
            parameters: parameters,
            encoder: selectedEncoder,
            type: type.self
        )
    }
}
