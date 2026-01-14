//
//  HomeRepositoryProtocol.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 28/12/2025.
//

import Foundation
import Core

protocol HomeRepositoryProtocol {
    func fetchAccountHolder(completion: @escaping (Result<AccountHolder, RepositoryErrors>) -> Void) async
    
    func fetchSettledTransactionsBetween(minDate: Date, maxDate: Date, completion: @escaping (Result<[FeedItem], RepositoryErrors>) -> Void) async
}
