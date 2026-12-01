public import W3C

extension W3C.Appmanifest {

    /// A display mode, the value of the `display` member.
    public enum Display: String, Sendable, Hashable, CaseIterable {

        case fullscreen

        case standalone

        case minimalUI = "minimal-ui"

        case browser
    }
}
