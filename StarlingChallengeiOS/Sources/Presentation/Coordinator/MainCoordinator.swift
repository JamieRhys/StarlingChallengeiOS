//
//  MainCoordinator.swift
//  StarlingChallengeiOS
//
//  Created by Jamie-Rhys Edwards on 27/12/2025.
//

import UIKit
import Core
import OSLog

final class MainCoordinator: CoordinatorProtocol {
    var childCoordinators = [CoordinatorProtocol]()
    
    var navController: UINavigationController
    
    private let networkClient: NetworkClientProtocol
    private let starlingApiService: StarlingBankApiServiceProtocol
    private let persistenceStore: PersistenceStoreProtocol
    
    init(
        navController: UINavigationController,
        networkClient: NetworkClientProtocol = NetworkClient(),
        starlingApiService: StarlingBankApiServiceProtocol = StarlingBankApiService(networkClient: NetworkClient()),
        persistenceStore: PersistenceStoreProtocol = PersistenceStore(),
    ) {
        self.navController = navController
        
        self.networkClient = networkClient
        self.starlingApiService = starlingApiService
        self.persistenceStore = persistenceStore
    }
    
    func start() {
        showHomeScreen()
    }
    
    func childDidFinish(_ child: CoordinatorProtocol) {
        // Iterate through childCoordinators to try to and find the child coordinator
        // to be removed.
        for (index, coordinator) in childCoordinators.enumerated() {
            if coordinator === child {
                // If we've found the coordinator to be removed. Do just that.
                Logger.viewcycle.info("Removing child coordinator.")
                childCoordinators.remove(at: index)
                break
            }
        }
    }
    
    func end() {
        
    }
    
    private func showHomeScreen() {
        Logger.viewcycle.info("Showing Home Screen.")
    }
}
