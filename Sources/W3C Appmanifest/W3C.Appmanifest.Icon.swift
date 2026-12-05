public import IETF_RFC_3986
public import W3C

extension W3C.Appmanifest {

    /// An image resource in the `icons` member.
    public struct Icon: Sendable, Hashable {

        /// The `src` member, as written.
        public var src: IETF.RFC.`3986`.URI

        /// The `sizes` member. Empty when the member is absent.
        public var sizes: [Size]

        /// The `type` member, as a media type.
        public var type: String?

        /// The `purpose` member. Empty when the member is absent, which means `any`.
        public var purpose: [Purpose]

        public init(
            src: IETF.RFC.`3986`.URI,
            sizes: [Size] = [],
            type: String? = nil,
            purpose: [Purpose] = []
        ) {
            self.src = src
            self.sizes = sizes
            self.type = type
            self.purpose = purpose
        }
    }
}
