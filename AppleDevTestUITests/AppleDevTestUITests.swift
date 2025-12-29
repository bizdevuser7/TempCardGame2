//
//  AppleDevTestUITests.swift
//  AppleDevTestUITests
//
//  Created by Brett Nenninger on 11/30/25.
//

import XCTest

final class AppleDevTestUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()
        app.activate()
        let element = app/*@START_MENU_TOKEN@*/.buttons["button"]/*[[".otherElements.buttons[\"button\"]",".buttons",".buttons[\"button\"]"],[[[-1,2],[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        element.tap()
        element.tap()
        XCTAssertTrue(app.buttons["button"].exists, "Button is not visible")
        XCTAssertTrue(app.staticTexts.matching(identifier: "1").element.exists, "Text is not visible")
        element.tap()
        element.tap()

        
        
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
