//
//  HomeCoordinator.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 29/12/2025.
//

import OSLog
import UIKit

import Core

public final class HomeCoordinator: CoordinatorProtocol {
    public var childCoordinators = [CoordinatorProtocol]()
    public var navController: UINavigationController
    
    private let repository: HomeRepositoryProtocol
    private let parentCoordinator: CoordinatorProtocol
    
    public init(
        navController: UINavigationController,
        parentCoordinator: CoordinatorProtocol,
        persistenceStore: PersistenceStoreProtocol,
        apiService: StarlingBankApiServiceProtocol,
    ) {
        self.navController = navController
        self.parentCoordinator = parentCoordinator
        self.repository = HomeRepository(
            apiService: apiService,
            persistenceStore: persistenceStore,
        )
    }
    
    public func start() {
        Task {
            await repository.fetchAccountHolder { result in
                switch result {
                    case .success(let accountHolder):
                        Logger.statistics.info("Account Holder fetched: \(accountHolder.uuid)")
                    case .failure(let error):
                        Logger.statistics.error("Failed to fetch Account Holder: \(error)")
                }
            }
        }
    }
    
    public func childDidFinish(_ child: any Core.CoordinatorProtocol) {
        
    }
    
    public func end() {
        
    }
    
    
}
