public import IETF_RFC_3986
public import IETF_RFC_5646
public import IETF_RFC_9110
public import W3C

extension W3C {

    /// A web application manifest, as the W3C Web Application Manifest defines it.
    ///
    /// Each property holds a manifest member as it is written. Nothing is resolved or
    /// defaulted: URL members stay relative references, and a missing member is `nil` or empty.
    public struct Appmanifest: Sendable, Hashable {

        /// The `name` member.
        public var name: String?

        /// The `short_name` member.
        public var shortName: String?

        /// The `description` member.
        public var description: String?

        /// The `id` member, as written.
        public var id: IETF.RFC.`3986`.URI?

        /// The `start_url` member, as written.
        public var startURL: IETF.RFC.`3986`.URI?

        /// The `scope` member, as written.
        public var scope: IETF.RFC.`3986`.URI?

        /// The `display` member.
        public var display: Display?

        /// The `orientation` member.
        public var orientation: Orientation?

        /// The `icons` member.
        public var icons: [Icon]

        /// The `theme_color` member, as a CSS color.
        public var themeColor: String?

        /// The `background_color` member, as a CSS color.
        public var backgroundColor: String?

        /// The `lang` member, as a language tag.
        public var lang: IETF.RFC.`5646`.Tag?

        /// The `dir` member.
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

    /// The manifest's media type, `application/manifest+json`.
    public static let mediaType = IETF.RFC.`9110`.MediaType("application", "manifest+json")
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
