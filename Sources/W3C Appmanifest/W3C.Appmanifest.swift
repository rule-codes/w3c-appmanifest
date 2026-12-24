import IANA_Media_Types
public import IETF_RFC_3986
public import IETF_RFC_5646
public import IETF_RFC_9110
import Product_Macro
public import W3C

extension W3C {

    @Memberwise
    @frozen public struct Appmanifest: Hashable {

        public var name: String?

        public var shortName: String?

        public var description: String?

        public var id: IETF.RFC.`3986`.URI?

        public var startURL: IETF.RFC.`3986`.URI?

        public var scope: IETF.RFC.`3986`.URI?

        public var display: Display?

        public var orientation: Orientation?

        public var icons: [Icon] = []

        public var themeColor: String?

        public var backgroundColor: String?

        public var lang: IETF.RFC.`5646`.Tag?

        public var dir: Direction?
    }
}

extension W3C.Appmanifest {

    public static let mediaType = IETF.RFC.`9110`.MediaType.webManifest
}
