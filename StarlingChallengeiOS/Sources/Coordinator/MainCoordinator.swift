//
//  MainCoordinator.swift
//  StarlingChallengeiOS
//
//  Created by Jamie-Rhys Edwards on 27/12/2025.
//

import UIKit
import Core
import OSLog

// import Home

/// The root coordinator to control the overall navigation flow for the application.
///
/// This will delegate the `UINavigationController` to its child coordinators as needed.
final class MainCoordinator: CoordinatorProtocol {
    var childCoordinators = [CoordinatorProtocol]()
    
    var navController: UINavigationController
    
    private let starlingApiService: StarlingBankApiServiceProtocol
    private let persistenceStore: PersistenceStoreProtocol
    
    /// Initialiser for `MainCoordinator`.
    ///
    /// - Parameters:
    ///     - navController: A requried implementation of `UINavigationController`.
    ///     - starlingApiService: An optional instantiation of `StarlingApiServiceProtocol`. Provided to allow for testing in the future.
    ///     - persistenceStore: An optional instantiation of `PersistenceStoreProtocol`. Provided to allow for testing in the future.
    init(
        navController: UINavigationController,
        starlingApiService: StarlingBankApiServiceProtocol = StarlingBankApiService(networkClient: NetworkClient()),
        persistenceStore: PersistenceStoreProtocol = PersistenceStore(),
    ) {
        self.navController = navController
        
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
//        let child = HomeCoordinator(
//            navController: navController,
//            parentCoordinator: self,
//            persistenceStore: persistenceStore,
//            apiService: starlingApiService,
//        )
//        
//        childCoordinators.append(child)
//        child.start()
//        Logger.viewcycle.info("Showing Home Screen.")
    }
}
