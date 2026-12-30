//
//  PaCenterPatchTests.swift
//  LocoKit2
//
//  What this fork changes (PA-CENTER-PATCHES.md): strings that need no resource bundle, and a
//  stationary sleep-cycle cap that stays upstream's until a host raises it.

import XCTest
@testable import LocoKit2

final class PaCenterPatchTests: XCTestCase {

    func testStringsAreReadWithoutBundleModule() {
        // These go through `Bundle.locoKit2`, which falls back to the main bundle (the English keys)
        // where `Bundle.module` would stop the app.
        XCTAssertFalse(MovingState.stationary.stringValue.isEmpty)
        XCTAssertFalse(ActivityType.walking.displayName.isEmpty)
        XCTAssertFalse(ImportExportError.importCancelled.localizedDescription.isEmpty)
    }

    func testStationarySleepCycleCapIsUpstreamsByDefault() async {
        let cap = await TimelineRecorder.stationarySleepCycleCap
        XCTAssertEqual(cap, 30)
    }

}
