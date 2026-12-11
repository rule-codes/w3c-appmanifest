public import W3C

extension W3C.Appmanifest {

    @frozen public enum Direction: String, Sendable, Hashable, CaseIterable {

        case ltr

        case rtl

        case auto
    }
}
