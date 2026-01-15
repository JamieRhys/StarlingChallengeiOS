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
    private weak let parentCoordinator: CoordinatorProtocol?
    
    private let viewModel: HomeViewModel
    private let vc: HomeViewController
    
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
        
        self.viewModel = HomeViewModel(
            repository: repository
        )
        
        self.vc = HomeViewController(viewModel: viewModel)
    }
    
    public func start() {
        vc.coordinator = self
        navController.setViewControllers([vc], animated: true)
    }
    
    public func childDidFinish(_ child: any Core.CoordinatorProtocol) {
        
    }
    
    public func end() {
        
    }
    
    
}
