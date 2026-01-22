//
//  StarlingBankApiServiceProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 19/12/2025.
//

import Foundation

/// Defines the contract for interacting with the Starling Bank API.
///
/// This protocol exposes high-level, domain specific operations backed by the
/// Starling Bank API. It abstracts away networking, endpoints and decoding details.
///
/// It's also intended to be used for unit tests.
public protocol StarlingBankApiServiceProtocol {
    
    /// Fetches the account holder information including the account type they hold as well as the uid
    ///
    /// This function performs asynchronously to retrieve details of the account holder and attemtps to
    /// decode the result via the completion handler.
    ///
    /// - Parameter completion: The completion handler called with either the decoded
    /// `AccountHolderDto` or an error if the request fails.
    /// - Throws: `ApiErrors` if there is a failure with the API request
    /// - Returns: the `AccountHolderDto` which holds all accounts associated with the access token.
    func fetchAccountHolder() async throws -> AccountHolderDto
    
    
    /// Fetches the currently authenticated individual information.
    ///
    /// This function performs asynchronously to retrieve  details of the authenticated
    /// individual and attempts to decode the result via a completion handler.
    ///
    /// - Parameter completion: The completion handler called with either the decoded
    /// `IndividualDto` or an error if the request fails.
    /// - Throws: `ApiErrors` if there is a failure with the API request
    /// - Returns: the `IndividualDto` which holds the individuals information associated with the access token.
    func fetchIndividual() async throws -> IndividualDto
    
    /// Fetches all accounts relating to an individual using their access token.
    ///
    /// This function performs asynchronously to retrieve the accounts of the authenticated individual and attempts
    /// to decode the result via a completion handler.
    ///
    /// - Parameter completion: The completion handler called with either the decoded
    /// `AccountsResponseDto` or an error if the request fails.
    /// - Throws: `ApiErrors` if there is a failure with the API request
    /// - Returns: the `AccountsResponseDto` which holds all accounts associated with the access token.
    func fetchAccounts() async throws -> AccountsResponseDto
    
    /// Fetches all `FeedItem`'s within a given `changesSince` timeframe for the selected account.
    ///
    /// This function performs asynchronously to retrieve the feed items of the aunthenticated individuals chosen account.
    /// It then attempts to decode the result via a completion handler.
    ///
    /// - Parameters:
    ///     - accountUid: The account unique identifier as a `String` type. This points to the chosen account to acquire the `FeedItemDto`'s.
    ///     - categoryUid: The sub-division of an account. The default category holds the main balance and transactions. This is used normally.
    ///     - changesSince: A `Date` mapped to a `String` type of the time scale wanted to be retrieved. E.g. the last week.
    ///     - completion: The completion handler called with either the decoded `FeedResponseDto` if successful or an error if the request fails.
    /// - Throws: `ApiErrors` if there is a failure with the API request
    /// - Returns: The `FeedResponseDto` which holds all transactions within the `changesSince` timestamp.
    func fetchFeed(accountUid: String, categoryUid: String, changesSince: String) async throws -> FeedResponseDto
    
    /// Fetches settled `FeedItem`'s within a given start and end date.
    ///
    /// - Parameters
    ///     - accountUid: The account unique identifier as a `String` Type. This points to the chosen account to acquire the `FeedItemDto`'s.
    ///     - minDate: The minimum transaction timestamp to acquire.
    ///     - maxDate: The maximum transaction timestamp to acquire.
    ///     - completion: The completion handler called with either the decoded `FeedResponseDto` if successful or an error if the request fails.
    /// - Throws: `ApiErrors` if there is a failure with the API request
    /// - Returns: the `FeedResponseDto` which holds all transactions within the given `minDate` and `maxDate` timestamps.
    func fetchSettledTransactionsBetween(accountUid: String, minDate: String, maxDate: String) async throws -> FeedResponseDto
    
    /// Fetches the `BalanceDto` for the provided account UUID.
    ///
    /// - Parameters:
    ///     - accountUid: The account unique identifier as a `String` type. This points to the chosen account to acquire thet `BalanceDto`.
    ///     - completion: The completion handler called with either the decoded `BalanceDto` if successful, or an error if the request fails.
    /// - Throws: `ApiErrors` if there is a failure with the API request
    /// - Returns: the `BalanceDto` which holds all balance information associated with the `accountUid`.
    func fetchBalance(accountUid: String) async throws -> BalanceDto
    
    /// Fetches all savings goals associated with the provided account.
    ///
    /// - Parameter accountUid: The account unique identifier s aa `String` type. This points to the chosen account to acquire all savings goals associated.
    /// - Throws: `ApiErrors` if there is a failure with the API request.
    /// - Returns: `SavingsGoalResponse` which contains an array of all `SavingsGoalDto` if present.
    func fetchSavingsGoals(accountUid: String) async throws -> SavingsGoalResponseDto
    
    /// Fetches the savings goal associated with the provided account and savings goal uid.
    ///
    /// - Parameters:
    ///     - accountUid: The account unique identifier as a `String` type. This points to the chosen account to acquire the savings goal.
    ///     - savingsGoalUid: The unique identifier as a `String` type for the savings goal in question.
    /// - Throws: `ApiErrors` if there is a failure with the API request.
    /// - Returns: `SavingsGoalDto` which houses all data related to the savings goal.
    func fetchSavingsGoal(accountUid: String, savingsGoalUid: String) async throws -> SavingsGoalDto
    
    /// Creates a savings goal for the provided account.
    ///
    /// - Parameters:
    ///     - accountUid: The account unique identifier as a `String` type. This points to the chosen account to create the space.
    ///     - using: The `CreateSavingsGoalRequestDto` which provides all data needed to create the space.
    /// - Throws: `ApiErrors` if there is failure in the API request.
    /// - Returns: A `SavingsGoalResponseDto` which houses the unique identifier as well as a flag to let us know if it was successful in creating the space.
    func createSavingsGoal(accountUid: String, using request: CreateSavingsGoalRequestDto) async throws -> UpdateSavingsGoalResponseDto
    
    /// Transfers the provided `CurrencyAndAmountDto` to the savings goal in question.
    ///
    /// - Parameters:
    ///     - accountUid: The account unique identifier as a `String` type. This points to the chosen account the space is held.
    ///     - savingsGoalUid: The unique identifier for the savings goal in question.
    ///     - transferUid: This is generated by us and provided to the API. This will then be returned to us with a success flag.
    ///     - using: The `CurrencyAndAmountDto` that contains the round up amount to send to the space.
    /// - Throws: `ApiErrors` if there is a failure in the API request.
    /// - Returns: A `SavingsGoalTransferResponseDto` that contains the `transferUid` and `success` flag.
    func sendToSavingsGoal(accountUid: String, savingsGoalUid: String, transferUid: String, using request: CurrencyAndAmountDto) async throws -> SavingsGoalTransferResponseDto
}
