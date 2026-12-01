public import W3C

extension W3C.Appmanifest {

    /// An orientation lock type, the value of the `orientation` member.
    public enum Orientation: String, Sendable, Hashable, CaseIterable {

        case any

        case natural

        case landscape

        case portrait

        case portraitPrimary = "portrait-primary"

        case portraitSecondary = "portrait-secondary"

        case landscapePrimary = "landscape-primary"

        case landscapeSecondary = "landscape-secondary"
    }
}
