public import IETF_RFC_8259
public import W3C

extension W3C.Appmanifest {

    /// Why a manifest could not be read.
    public enum Error: Swift.Error, Sendable, Equatable {

        /// The text is not valid JSON.
        case json(IETF.RFC.`8259`.Error)

        /// The JSON value is not an object.
        case notObject
    }
}
