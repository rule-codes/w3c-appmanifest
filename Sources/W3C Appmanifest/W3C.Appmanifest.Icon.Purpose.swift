public import W3C

extension W3C.Appmanifest.Icon {

    @frozen public enum Purpose: String, Sendable, Hashable, CaseIterable {

        case monochrome

        case maskable

        case any
    }
}
