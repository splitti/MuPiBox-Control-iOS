import XCTest
@testable import MuPiBoxCore

final class CompanionLinksTests: XCTestCase {
    func testLocalCompanionUsesLiteralLanOrigin() {
        XCTAssertEqual(CompanionLinks.local(BoxEndpoint(name: "Box", host: "192.168.1.5"))?.absoluteString, "http://192.168.1.5:8090/app/")
        XCTAssertNil(CompanionLinks.local(BoxEndpoint(name: "Box", host: "mupibox.local")))
        XCTAssertNil(CompanionLinks.local(BoxEndpoint(name: "Box", host: "evil.example")))
        XCTAssertNil(CompanionLinks.local(BoxEndpoint(name: "Box", host: "user@localhost")))
        XCTAssertNil(CompanionLinks.local(BoxEndpoint(name: "Box", host: "localhost/path")))
        XCTAssertNil(CompanionLinks.local(BoxEndpoint(name: "Box", host: "8.8.8.8")))
        XCTAssertNil(CompanionLinks.local(BoxEndpoint(name: "Box", host: "0172.16.0.1")))
        XCTAssertEqual(CompanionLinks.hosted.absoluteString, "https://app.mupibox.de/")
    }
}
