import Foundation

// PA-CENTER PATCH: `Bundle.module` stops the app (`fatalError`) when the package's resource
// bundle is not in it, and an app packaged without Xcode (nsh) does not carry one. The strings
// come from that bundle when it is there; without it they are their English keys.
extension Bundle {
    static let locoKit2: Bundle = {
        let name = "LocoKit2_LocoKit2.bundle"
        let places = [Bundle.main.resourceURL, Bundle(for: LocoKit2BundleFinder.self).resourceURL, Bundle.main.bundleURL]
        for case let place? in places {
            if let bundle = Bundle(url: place.appendingPathComponent(name)) {
                return bundle
            }
        }
        return .main
    }()
}

private final class LocoKit2BundleFinder {}
