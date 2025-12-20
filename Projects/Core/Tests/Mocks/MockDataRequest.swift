//
//  MockDataRequest.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 20/12/2025.
//

import Foundation
import Alamofire
@testable import Core

final class MockDataRequest: DataRequestProtocol {
    var validateCalled = false
    var validateStatusCode: Range<Int>?
    var responseDecodableCalled = false
    
    // Store completion to call later
    private var storedCompletion: Any?
    
    @discardableResult
    func validate(statusCode: Range<Int>) -> Self {
        validateCalled = true
        validateStatusCode = statusCode
        return self
    }
    
    @discardableResult
    func responseDecodable<T: Decodable>(
        of type: T.Type,
        completionHandler: @escaping (AFDataResponse<T>) -> Void
    ) -> Self {
        responseDecodableCalled = true
        
        // If we have a stored completion for this type, call it
        if let completion = storedCompletion as? (AFDataResponse<T>) -> Void {
            completion as? (AFDataResponse<T>) -> Void
        }
        
        // Call immediately if response is set
        if let response = mockResponse as? AFDataResponse<T> {
            completionHandler(response)
        }
        
        return self
    }
    
    // Helper to set response
    var mockResponse: Any?
    
    func setResponse<T>(_ response: AFDataResponse<T>) {
        mockResponse = response
    }
}
