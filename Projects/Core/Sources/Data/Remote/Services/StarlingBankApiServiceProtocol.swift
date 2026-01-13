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
    func fetchAccountHolder(completion: @escaping (Result<AccountHolderDto, ApiErrors>) -> Void)
    
    /// Fetches the currently authenticated individual information.
    ///
    /// This function performs asynchronously to retrieve  details of the authenticated
    /// individual and attempts to decode the result via a completion handler.
    ///
    /// - Parameter completion: The completion handler called with either the decoded
    /// `IndividualDto` or an error if the request fails.
    func fetchIndividual(completion: @escaping (Result<IndividualDto, ApiErrors>) -> Void)
    
    /// Fetches all accounts relating to an individual using their access token.
    ///
    /// This function performs asynchronously to retrieve the accounts of the authenticated individual and attempts
    /// to decode the result via a completion handler.
    ///
    /// - Parameter completion: The completion handler called with either the decoded
    /// `AccountsResponseDto` or an error if the request fails.
    func fetchAccounts(completion: @escaping (Result<AccountsResponseDto, ApiErrors>) -> Void)
    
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
    func fetchFeed(
        accountUid: String,
        categoryUid: String,
        changesSince: String,
        completion: @escaping (Result<FeedResponseDto, ApiErrors>) -> Void
    )
    
    /// Fetches settled `FeedItem`'s within a given start and end date.
    ///
    /// - Parameters
    ///     - accountUid: The account unique identifier as a `String` Type. This points to the chosen account to acquire the `FeedItemDto`'s.
    ///     - minDate: The minimum transaction timestamp to acquire.
    ///     - maxDate: The maximum transaction timestamp to acquire.
    ///     - completion: The completion handler called with either the decoded `FeedResponseDto` if successful or an error if the request fails.
    func fetchSettledTransactionsBetween(
        accountUid: String,
        minDate: String,
        maxDate: String,
        completion: @escaping (Result<FeedResponseDto, ApiErrors>) -> Void
    )
    
    /// Fetches the `BalanceDto` for the provided account UUID.
    ///
    /// - Parameters:
    ///     - accountUid: The account unique identifier as a `String` type. This points to the chosen account to acquire thet `BalanceDto`.
    ///     - completion: The completion handler called with either the decoded `BalanceDto` if successful, or an error if the request fails.
    func fetchBalance(accountUid: String, completion: @escaping (Result<BalanceDto, ApiErrors>) -> Void)
}
