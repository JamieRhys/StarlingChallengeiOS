//
//  CoordinatorProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 28/12/2025.
//

import UIKit

/// The blueprint for all coordinators used within the application.
///
/// The `CoordinatorProtocol` is used to decouple `ViewControllers` from navigation
/// logic, allowing for better reusablitiy and easier dependency injection.
public protocol CoordinatorProtocol: AnyObject {
    /// An array of active child coordinators.
    /// Storing child coordinators prevents them from being deallocated while their flow is active.
    var childCoordinators: [CoordinatorProtocol] { get set }
    
    /// The stack used to manage the display of `ViewControllers`.
    /// - Note: Every coordinator that depends on `CoordinatorProtocol` must own or be
    /// provided a `UINavigationController` to drive the flow.
    var navController: UINavigationController { get set }
    
    /// The coordinators entry point.
    func start()
    
    /// Called when a child has finished and needs to be deallocated.
    ///
    /// - Parameter child: The child Coordinator to be deallocated from `childCoordinators`.
    func childDidFinish(_ child: CoordinatorProtocol)
    
    /// The coordinators final point before being deallocated.
    func end()
}
