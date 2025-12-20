//
//  NetworkClientTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 20/12/2025.
//

import XCTest
import Alamofire
import Cuckoo

@testable import Core

final class NetworkClientTests: XCTestCase {
// MARK: Setup and Teardown
    
    private struct TestDto: Codable, Equatable {
        let id: String
    }
    
    var sut: NetworkClient!
    var mockSession: MockSessionProtocol!
    var mockDataRequest: MockDataRequest!
    
    override func setUp() {
        super.setUp()
        self.mockSession = MockSessionProtocol()
        self.mockDataRequest = MockDataRequest()
        self.sut = NetworkClient(session: mockSession)
    }
    
    override func tearDown() {
        self.sut = nil
        self.mockDataRequest = nil
        self.mockSession = nil
        super.tearDown()
    }
    
// MARK: Tests
    
    func test_request_when200_thenReturnsDecodedJsonObject() {
        // Setup
        let expected = TestDto(id: "123")
        let testURL = URL(string: "https://api.test.com/endpoint")
        
        stub(mockSession) { stub in
            when(stub.request(
                any(URLConvertible.self),
                method: any(),
                headers: any(),
            )).thenReturn(mockDataRequest)
        }
        
        let successResponse = AFDataResponseHelper.success(expected)
        mockDataRequest.setResponse(successResponse)
        
        var actual: Result<TestDto, ApiErrors>?
        
        // When
        sut.request(
            url: testURL!,
            headers: nil,
            method: .get,
            type: TestDto.self,
        ) { result in
            actual = result
        }
        
        verify(mockSession).request(
            any(),
            method: equal(to: .get),
            headers: any()
        )
        
        XCTAssertTrue(mockDataRequest.validateCalled)
        XCTAssertTrue(mockDataRequest.responseDecodableCalled)
        
        guard case .success(let value) = actual else {
            XCTFail("Expected success but got failure")
            return
        }
        
        // Verify
        XCTAssertEqual(value, expected)
    }
    
    func test_request_whenStatusCodeIs401_thenReturnsApiError() {
        // Setup
        let expected = ApiErrors.unauthorised
        let testURL = URL(string: "https://api.test.com/endpoint")!

        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any()))
                .thenReturn(mockDataRequest)
        }

        let afError = AFError.responseValidationFailed(
            reason: .unacceptableStatusCode(code: 401)
        )
        let errorResponse: AFDataResponse<TestDto> =
            AFDataResponseHelper.failure(statusCode: 401, error: afError)

        mockDataRequest.setResponse(errorResponse)

        var actual: Result<TestDto, ApiErrors>?

        // When
        sut.request(
            url: testURL,
            headers: nil,
            method: .get,
            type: TestDto.self
        ) { result in
            actual = result
        }

        // Then
        guard case .failure(let error) = actual else {
            XCTFail("Expected failure but got success")
            return
        }

        // Verify
        XCTAssertEqual(error, expected)
    }
    
    func test_request_whenStatusCodeIs403_thenReturnsApiError() {
        // Setup
        let expected = ApiErrors.forbidden
        let testURL = URL(string: "https://api.test.com/endpoint")!

        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any()))
                .thenReturn(mockDataRequest)
        }

        let afError = AFError.responseValidationFailed(
            reason: .unacceptableStatusCode(code: 403)
        )
        let errorResponse: AFDataResponse<TestDto> =
            AFDataResponseHelper.failure(statusCode: 403, error: afError)

        mockDataRequest.setResponse(errorResponse)

        var actual: Result<TestDto, ApiErrors>?

        // When
        sut.request(
            url: testURL,
            headers: nil,
            method: .get,
            type: TestDto.self
        ) { result in
            actual = result
        }

        // Then
        guard case .failure(let error) = actual else {
            XCTFail("Expected failure but got success")
            return
        }

        // Verify
        XCTAssertEqual(error, expected)
    }
    
    func test_request_whenStatusCodeIs404_thenReturnsApiError() {
        // Setup
        let expected = ApiErrors.notFound
        let testURL = URL(string: "https://api.test.com/endpoint")!

        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any()))
                .thenReturn(mockDataRequest)
        }

        let afError = AFError.responseValidationFailed(
            reason: .unacceptableStatusCode(code: 404)
        )
        let errorResponse: AFDataResponse<TestDto> =
            AFDataResponseHelper.failure(statusCode: 404, error: afError)

        mockDataRequest.setResponse(errorResponse)

        var actual: Result<TestDto, ApiErrors>?

        // When
        sut.request(
            url: testURL,
            headers: nil,
            method: .get,
            type: TestDto.self
        ) { result in
            actual = result
        }

        // Then
        guard case .failure(let error) = actual else {
            XCTFail("Expected failure but got success")
            return
        }

        // Verify
        XCTAssertEqual(error, expected)
    }
    
    func test_request_whenStatusCodeIs429_thenReturnsApiError() {
        // Setup
        let expected = ApiErrors.tooManyRequests
        let testURL = URL(string: "https://api.test.com/endpoint")!

        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any()))
                .thenReturn(mockDataRequest)
        }

        let afError = AFError.responseValidationFailed(
            reason: .unacceptableStatusCode(code: 429)
        )
        let errorResponse: AFDataResponse<TestDto> =
            AFDataResponseHelper.failure(statusCode: 429, error: afError)

        mockDataRequest.setResponse(errorResponse)

        var actual: Result<TestDto, ApiErrors>?

        // When
        sut.request(
            url: testURL,
            headers: nil,
            method: .get,
            type: TestDto.self
        ) { result in
            actual = result
        }

        // Then
        guard case .failure(let error) = actual else {
            XCTFail("Expected failure but got success")
            return
        }

        // Verify
        XCTAssertEqual(error, expected)
    }
    
    func test_request_whenStatusCodeIs500_thenReturnsApiError() {
        // Setup
        let expected = ApiErrors.internalServerError
        let testURL = URL(string: "https://api.test.com/endpoint")!

        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any()))
                .thenReturn(mockDataRequest)
        }

        let afError = AFError.responseValidationFailed(
            reason: .unacceptableStatusCode(code: 500)
        )
        let errorResponse: AFDataResponse<TestDto> =
            AFDataResponseHelper.failure(statusCode: 500, error: afError)

        mockDataRequest.setResponse(errorResponse)

        var actual: Result<TestDto, ApiErrors>?

        // When
        sut.request(
            url: testURL,
            headers: nil,
            method: .get,
            type: TestDto.self
        ) { result in
            actual = result
        }

        // Then
        guard case .failure(let error) = actual else {
            XCTFail("Expected failure but got success")
            return
        }

        // Verify
        XCTAssertEqual(error, expected)
    }
    
    func test_request_whenStatusCodeIsUnknown_thenReturnsApiError() {
        // Setup
        let expected = ApiErrors.unknownStatusCode(1924)
        let testURL = URL(string: "https://api.test.com/endpoint")!

        stub(mockSession) { stub in
            when(stub.request(any(), method: any(), headers: any()))
                .thenReturn(mockDataRequest)
        }

        let afError = AFError.responseValidationFailed(
            reason: .unacceptableStatusCode(code: 1924)
        )
        let errorResponse: AFDataResponse<TestDto> =
            AFDataResponseHelper.failure(statusCode: 1924, error: afError)

        mockDataRequest.setResponse(errorResponse)

        var actual: Result<TestDto, ApiErrors>?

        // When
        sut.request(
            url: testURL,
            headers: nil,
            method: .get,
            type: TestDto.self
        ) { result in
            actual = result
        }

        // Then
        guard case .failure(let error) = actual else {
            XCTFail("Expected failure but got success")
            return
        }

        // Verify
        XCTAssertEqual(error, expected)
    }
}
