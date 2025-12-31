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
}
