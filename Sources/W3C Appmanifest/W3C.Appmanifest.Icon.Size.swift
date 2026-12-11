public import W3C

extension W3C.Appmanifest.Icon {

    @frozen public enum Size: Sendable, Hashable {

        case any

        case pixels(width: Int, height: Int)
    }
}

extension W3C.Appmanifest.Icon.Size {

    public init?(_ token: Substring) {
        if W3C.Appmanifest.lowercased(token) == "any" {
            self = .any
            return
        }
        guard let separator = token.firstIndex(where: { $0 == "x" || $0 == "X" }),
            let width = Self.dimension(token[..<separator]),
            let height = Self.dimension(token[token.index(after: separator)...])
        else {
            return nil
        }
        self = .pixels(width: width, height: height)
    }

    public var token: String {
        switch self {
        case .any:
            return "any"

        case .pixels(let width, let height):
            return "\(width)x\(height)"
        }
    }

    private static func dimension(_ digits: Substring) -> Int? {
        guard let first = digits.first, first != "0",
            digits.allSatisfy({ $0.isASCII && $0.isNumber })
        else {
            return nil
        }
        return Int(digits)
    }
}
