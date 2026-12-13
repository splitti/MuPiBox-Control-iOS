import Foundation

/// Browser handoff to the established scoped pairing flow. No authentication
/// credential, cookie or pairing code is read or transferred by this app.
/// HTTP handoff uses only literal LAN addresses, not unpinned DNS names.
public enum CompanionLinks {
    public static let hosted = URL(string: "https://app.mupibox.de/")!

    public static func local(_ box: BoxEndpoint) -> URL? {
        guard let endpoint = try? LocalEndpointValidator.validate(box),
              endpoint.host.utf8.allSatisfy({ (48...57).contains($0) || (65...70).contains($0) || (97...102).contains($0) || [46, 58].contains($0) }),
              endpoint.host.contains(".") || endpoint.host.contains(":"),
              let base = endpoint.baseURL,
              var components = URLComponents(url: base, resolvingAgainstBaseURL: false),
              components.user == nil, components.password == nil,
              components.host != nil, components.query == nil, components.fragment == nil else { return nil }
        // A browser may treat leading-zero IPv4 octets as octal.
        if !endpoint.host.contains(":") {
            let parts = endpoint.host.split(separator: ".", omittingEmptySubsequences: false)
            guard parts.count == 4, parts.allSatisfy({ part in
                guard let n = Int(part), (0...255).contains(n) else { return false }
                return String(n) == String(part)
            }) else { return nil }
        }
        components.path = "/app/"
        return components.url
    }
}
