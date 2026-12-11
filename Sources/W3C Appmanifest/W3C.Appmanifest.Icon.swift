public import IETF_RFC_3986
public import W3C

extension W3C.Appmanifest {

    @frozen public struct Icon: Sendable, Hashable {

        public var src: IETF.RFC.`3986`.URI

        public var sizes: [Size]

        public var type: String?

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
