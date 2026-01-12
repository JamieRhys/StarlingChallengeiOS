//
//  BalanceViewUITests.swift
//  StarlingChallengeiOSUITests
//
//  Created by Jamie-Rhys Edwards on 12/01/2026.
//

import XCTest
@testable import Home

final class BalanceViewUITests: XCTestCase {
// MARK: - Setup and Teardown
    
    var sut: BalanceView!
    
    override func tearDown() {
        sut = nil
        super.tearDown()
    }
    
    
// MARK: - Initialisation Tests
    
    func test_givenValidBalanceTitle_whenInitialisingView_thenCorrectTitleIsShown() {
        // Setup
        let expected = "Test Balance"
        
        // When
        sut = BalanceView(
            testAccessibilityIdentifier: "view.balance.test",
            balanceSize: BalanceViewSize.medium,
            titleText: expected
        )
        
        // Then and verify
        XCTAssertEqual(sut.titleLabel.text, expected)
    }
    
    func test_givenValidAccessibilityIdentifier_whenInitialisingView_thenCorrectIdentifierSet() {
        // Setup
        let expected = "view.balance.test"
        
        // When
        sut = BalanceView(
            testAccessibilityIdentifier: expected,
            balanceSize: BalanceViewSize.medium,
            titleText: "Test Balance"
        )
        
        // Then and Verify
        XCTAssertEqual(sut.accessibilityIdentifier, expected)
    }
    
    func test_whenInitialisingView_thenCorrectComponentsAddedToView() {
        // When
        sut = BalanceView(
            testAccessibilityIdentifier: "view.balance.test",
            balanceSize: .small,
            titleText: "Test Balance"
        )
        
        // Then and verify
        XCTAssertTrue(sut.subviews.contains(sut.stackView),)
        XCTAssertTrue(sut.stackView.contains(sut.titleLabel))
        XCTAssertTrue(sut.stackView.contains(sut.balanceLabel))
    }
    
    func test_givenSmallBalanceSize_whenInitialisingView_thenSmallBalanceVariantDisplayed() {
        // When
        sut = BalanceView(
            testAccessibilityIdentifier: "view.balance.small",
            balanceSize: BalanceViewSize.small,
            titleText: "Test Balance"
        )
        
        // Then and verify
        XCTAssertEqual(sut.titleLabel.font.pointSize, BalanceView.TitleSize.small)
        XCTAssertEqual(sut.balanceLabel.font.pointSize, BalanceView.LabelSize.small)
        XCTAssertEqual(sut.stackView.spacing, BalanceView.StackSpacing.small)
    }
    
    func test_givenMediumBalanceSize_whenInitialisingView_thenMediumBalanceVariantDisplayed() {
        // When
        sut = BalanceView(
            testAccessibilityIdentifier: "view.balance.medium",
            balanceSize: BalanceViewSize.medium,
            titleText: "Test Balance"
        )
        
        // Then and verify
        XCTAssertEqual(sut.titleLabel.font.pointSize, BalanceView.TitleSize.medium)
        XCTAssertEqual(sut.balanceLabel.font.pointSize, BalanceView.LabelSize.medium)
        XCTAssertEqual(sut.stackView.spacing, BalanceView.StackSpacing.medium)
    }
    
    func test_givenLargeBalanceSize_whenInitialisingView_thenLargeBalanceVariantDisplayed() {
        // When
        sut = BalanceView(
            testAccessibilityIdentifier: "view.balance.large",
            balanceSize: BalanceViewSize.large,
            titleText: "Test Balance"
        )
        
        // Then and verify
        XCTAssertEqual(sut.titleLabel.font.pointSize, BalanceView.TitleSize.large)
        XCTAssertEqual(sut.balanceLabel.font.pointSize, BalanceView.LabelSize.large)
        XCTAssertEqual(sut.stackView.spacing, BalanceView.StackSpacing.large)
    }
    
    // MARK: - Update function tests
    
    func test_givenEmptyString_whenUpdatingBalanceText_thenViewDisplaysUpdatedBalanceText() {
        // expected
        let initialExpected: String = ""
        let expected = "Updated Title"
        
        // Given
        sut = BalanceView(
            testAccessibilityIdentifier: "view.balance.test",
            balanceSize: .small,
            titleText: initialExpected,
        )
        
        // When
        sut.setBalanceText(expected)
        
        // Then and verify
        XCTAssertEqual(sut.balanceLabel.text, expected)
    }
}
