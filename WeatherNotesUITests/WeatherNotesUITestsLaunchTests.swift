//
//  WeatherNotesUITestsLaunchTests.swift
//  WeatherNotesUITests
//
//  Created by Yaroslav Tkachenko on 18.11.2025.
//

import XCTest

final class WeatherNotesUITestsLaunchTests: XCTestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
