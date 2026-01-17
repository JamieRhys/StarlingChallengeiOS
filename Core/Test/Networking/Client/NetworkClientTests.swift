//
//  NetworkClientTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 20/12/2025.
//

import XCTest
import Alamofire
import Cuckoo
import CoreTesting

@testable import Core

final class NetworkClientTests: XCTestCase {
// MARK: Setup and Teardown
    
    private struct TestDto: Codable, Equatable {
        let id: String
    }
    
    var sut: NetworkClient!
    var mockSession: MockSessionProtocol!
    var mockDataRequest: MockDataRequestProtocol!
    
    override func setUp() {
        super.setUp()
        self.mockSession = MockSessionProtocol()
        self.mockDataRequest = MockDataRequestProtocol()
        self.sut = NetworkClient(session: mockSession)
    }
    
    override func tearDown() {
        self.sut = nil
        self.mockDataRequest = nil
        self.mockSession = nil
        super.tearDown()
    }
    
// MARK: Tests
    
    func test_given200Status_whenRequestin_thenDecodedJsonObjectReturned() async throws {
        // Setup
        let expected = TestDto(id: "123")
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self)).thenReturn(expected))
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        // Given, when
        let actual = try await sut.request(
            url: testUrl,
            headers: nil,
            method: .get,
            parameters: nil as String?,
            encoder: URLEncodedFormParameterEncoder.default,
            type: TestDto.self,
        )
        
        // Then and verify
        XCTAssertEqual(actual, expected)
        verify(mockDataRequest).validate(statusCode: equal(to: 200..<300))
    }
    
    func test_given401StatusCode_whenRequesting_thenReturnsUnauthorisedApiError() async throws {
        // Setup
        let expected = ApiErrors.unauthorised
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        let afError = AFError.responseValidationFailed(reason: .unacceptableStatusCode(code: 401))
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self))).thenThrow(afError)
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        do {
            let _ = try await sut.request(
                url: testUrl,
                headers: nil,
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, got success")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_given403StatusCode_whenRequesting_thenReturnsForbiddenApiError() async throws {
        // Setup
        let expected = ApiErrors.forbidden
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        let afError = AFError.responseValidationFailed(reason: .unacceptableStatusCode(code: 403))
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self))).thenThrow(afError)
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        do {
            let _ = try await sut.request(
                url: testUrl,
                headers: nil,
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, got success")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_given404StatusCode_whenRequesting_thenReturnsNotFoundApiError() async throws {
        // Setup
        let expected = ApiErrors.notFound
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        let afError = AFError.responseValidationFailed(reason: .unacceptableStatusCode(code: 404))
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self))).thenThrow(afError)
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        do {
            let _ = try await sut.request(
                url: testUrl,
                headers: nil,
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, got success")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_given429StatusCode_whenRequesting_thenReturnsTooManyRequestsApiError() async throws {
        // Setup
        let expected = ApiErrors.tooManyRequests
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        let afError = AFError.responseValidationFailed(reason: .unacceptableStatusCode(code: 429))
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self))).thenThrow(afError)
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        do {
            let _ = try await sut.request(
                url: testUrl,
                headers: nil,
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, got success")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }

    func test_given500StatusCode_whenRequesting_thenReturnsInternalServerErrorApiError() async throws {
        // Setup
        let expected = ApiErrors.internalServerError
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        let afError = AFError.responseValidationFailed(reason: .unacceptableStatusCode(code: 500))
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self))).thenThrow(afError)
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        do {
            let _ = try await sut.request(
                url: testUrl,
                headers: nil,
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, got success")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_givenUnknownStatusCode_whenRequesting_thenReturnsUnknownStatusCodeApiError() async throws {
        // Setup
        let expected = ApiErrors.unknownStatusCode(1924)
        let testUrl = URL(string: "https://api.test.com/endpoint")!
        let afError = AFError.responseValidationFailed(reason: .unacceptableStatusCode(code: 1924))
        
        stub(mockDataRequest) { stub in
            when(stub.validate(statusCode: any())).thenReturn(mockDataRequest)
            when(stub.value(of: any(TestDto.Type.self))).thenThrow(afError)
        }
        
        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any(), parameters: nil as String?, encoder: any())).thenReturn(mockDataRequest)
        }
        
        do {
            let _ = try await sut.request(
                url: testUrl,
                headers: nil,
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, got success")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }
}
