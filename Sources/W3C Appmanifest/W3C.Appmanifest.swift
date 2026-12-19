import IANA_Media_Types
public import IETF_RFC_3986
public import IETF_RFC_5646
public import IETF_RFC_9110
public import W3C

extension W3C {

    @frozen public struct Appmanifest: Sendable, Hashable {

        public var name: String?

        public var shortName: String?

        public var description: String?

        public var id: IETF.RFC.`3986`.URI?

        public var startURL: IETF.RFC.`3986`.URI?

        public var scope: IETF.RFC.`3986`.URI?

        public var display: Display?

        public var orientation: Orientation?

        public var icons: [Icon]

        public var themeColor: String?

        public var backgroundColor: String?

        public var lang: IETF.RFC.`5646`.Tag?

        public var dir: Direction?

        public init(
            name: String? = nil,
            shortName: String? = nil,
            description: String? = nil,
            id: IETF.RFC.`3986`.URI? = nil,
            startURL: IETF.RFC.`3986`.URI? = nil,
            scope: IETF.RFC.`3986`.URI? = nil,
            display: Display? = nil,
            orientation: Orientation? = nil,
            icons: [Icon] = [],
            themeColor: String? = nil,
            backgroundColor: String? = nil,
            lang: IETF.RFC.`5646`.Tag? = nil,
            dir: Direction? = nil
        ) {
            self.name = name
            self.shortName = shortName
            self.description = description
            self.id = id
            self.startURL = startURL
            self.scope = scope
            self.display = display
            self.orientation = orientation
            self.icons = icons
            self.themeColor = themeColor
            self.backgroundColor = backgroundColor
            self.lang = lang
            self.dir = dir
        }
    }
}

extension W3C.Appmanifest {

    public static let mediaType = IETF.RFC.`9110`.MediaType.webManifest
}

extension W3C.Appmanifest {

    @available(*, deprecated, message: "pass lang as an IETF.RFC.`5646`.Tag")
    public init(
        name: String? = nil,
        shortName: String? = nil,
        description: String? = nil,
        id: IETF.RFC.`3986`.URI? = nil,
        startURL: IETF.RFC.`3986`.URI? = nil,
        scope: IETF.RFC.`3986`.URI? = nil,
        display: Display? = nil,
        orientation: Orientation? = nil,
        icons: [Icon] = [],
        themeColor: String? = nil,
        backgroundColor: String? = nil,
        lang: String?,
        dir: Direction? = nil
    ) {
        self.init(
            name: name,
            shortName: shortName,
            description: description,
            id: id,
            startURL: startURL,
            scope: scope,
            display: display,
            orientation: orientation,
            icons: icons,
            themeColor: themeColor,
            backgroundColor: backgroundColor,
            lang: Self.tag(lang),
            dir: dir
        )
    }
}
