public import W3C

extension W3C.Appmanifest {

    /// A text direction, the value of the `dir` member.
    public enum Direction: String, Sendable, Hashable, CaseIterable {

        case ltr

        case rtl

        case auto
    }
}
