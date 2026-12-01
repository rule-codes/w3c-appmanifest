public import W3C

extension W3C.Appmanifest.Icon {

    /// One keyword of an icon's `purpose` member.
    public enum Purpose: String, Sendable, Hashable, CaseIterable {

        case monochrome

        case maskable

        case any
    }
}
