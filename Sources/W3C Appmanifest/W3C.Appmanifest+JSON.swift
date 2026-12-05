public import IETF_RFC_3986
import IETF_RFC_5646
public import IETF_RFC_8259
public import W3C

extension W3C.Appmanifest {

    /// Reads a manifest from JSON text.
    public static func parse(_ bytes: [Byte]) throws(Error) -> Self {
        let value: IETF.RFC.`8259`.Value
        do throws(IETF.RFC.`8259`.Error) {
            value = try IETF.RFC.`8259`.Decode.parse(bytes)
        } catch {
            throw .json(error)
        }
        return try Self(value)
    }

    /// Writes a manifest as JSON text.
    public static func serialize(
        _ manifest: Self,
        options: IETF.RFC.`8259`.Encode.Options = IETF.RFC.`8259`.Encode.Options()
    ) -> [UInt8] {
        IETF.RFC.`8259`.Encode.encode(manifest.value, options: options)
    }
}

extension W3C.Appmanifest {

    /// Reads a manifest from a JSON value.
    ///
    /// Unknown members are ignored. A known member whose value has the wrong JSON type,
    /// is not one of its allowed keywords, is not a valid URI reference where one is
    /// required, or is not a valid language tag where one is required, is treated as absent.
    public init(_ value: IETF.RFC.`8259`.Value) throws(Error) {
        guard let object = value.object else { throw .notObject }
        self.init(
            name: object["name"]?.string,
            shortName: object["short_name"]?.string,
            description: object["description"]?.string,
            id: Self.uri(object["id"]),
            startURL: Self.uri(object["start_url"]),
            scope: Self.uri(object["scope"]),
            display: Self.keyword(object["display"]),
            orientation: Self.keyword(object["orientation"]),
            icons: object["icons"]?.array?.compactMap(Icon.init) ?? [],
            themeColor: object["theme_color"]?.string,
            backgroundColor: object["background_color"]?.string,
            lang: Self.tag(object["lang"]?.string),
            dir: Self.keyword(object["dir"])
        )
    }

    /// The manifest as a JSON object, with only the members that are present.
    public var value: IETF.RFC.`8259`.Value {
        var object = IETF.RFC.`8259`.Object()
        object["name"] = name.map { .string($0) }
        object["short_name"] = shortName.map { .string($0) }
        object["description"] = description.map { .string($0) }
        object["id"] = id.map { .string($0.value) }
        object["start_url"] = startURL.map { .string($0.value) }
        object["scope"] = scope.map { .string($0.value) }
        object["display"] = display.map(\.json)
        object["orientation"] = orientation.map(\.json)
        if !icons.isEmpty {
            object["icons"] = .array(IETF.RFC.`8259`.Array(icons.map(\.value)))
        }
        object["theme_color"] = themeColor.map { .string($0) }
        object["background_color"] = backgroundColor.map { .string($0) }
        object["lang"] = lang.map { .string($0.value) }
        object["dir"] = dir.map(\.json)
        return .object(object)
    }
}

extension W3C.Appmanifest.Icon {

    /// Reads an icon from a JSON value.
    ///
    /// Returns nil when the value is not an object, has no `src` that is a valid URI
    /// reference, or has a `purpose` member with no known keyword. Unknown `sizes`
    /// tokens and `purpose` keywords are dropped.
    public init?(_ value: IETF.RFC.`8259`.Value) {
        guard let object = value.object, let src = W3C.Appmanifest.uri(object["src"]) else { return nil }
        var purpose: [Purpose] = []
        if let text = object["purpose"]?.string {
            for keyword in W3C.Appmanifest.tokens(text) {
                if let known = Purpose(rawValue: W3C.Appmanifest.lowercased(keyword)),
                    !purpose.contains(known)
                {
                    purpose.append(known)
                }
            }
            if purpose.isEmpty && !W3C.Appmanifest.tokens(text).isEmpty { return nil }
        }
        self.init(
            src: src,
            sizes: object["sizes"]?.string.map { W3C.Appmanifest.tokens($0).compactMap(Size.init) } ?? [],
            type: object["type"]?.string,
            purpose: purpose
        )
    }

    /// The icon as a JSON object, with only the members that are present.
    public var value: IETF.RFC.`8259`.Value {
        var object: IETF.RFC.`8259`.Object = ["src": .string(src.value)]
        if !sizes.isEmpty {
            object["sizes"] = .string(sizes.map(\.token).joined(separator: " "))
        }
        object["type"] = type.map { .string($0) }
        if !purpose.isEmpty {
            object["purpose"] = .string(purpose.map(\.rawValue).joined(separator: " "))
        }
        return .object(object)
    }
}

extension W3C.Appmanifest {

    static func keyword<Keyword: RawRepresentable<String>>(_ value: IETF.RFC.`8259`.Value?) -> Keyword? {
        guard let text = value?.string else { return nil }
        return Keyword(rawValue: lowercased(Substring(text)))
    }

    static func uri(_ value: IETF.RFC.`8259`.Value?) -> IETF.RFC.`3986`.URI? {
        guard let text = value?.string else { return nil }
        do throws(IETF.RFC.`3986`.Error) {
            return try IETF.RFC.`3986`.URI(text)
        } catch {
            return nil
        }
    }

    static func tag(_ text: String?) -> IETF.RFC.`5646`.Tag? {
        guard let text else { return nil }
        do throws(IETF.RFC.`5646`.Error) {
            return try IETF.RFC.`5646`.Tag(text)
        } catch {
            return nil
        }
    }

    static func tokens(_ text: String) -> [Substring] {
        text.split(whereSeparator: { $0 == " " || $0 == "\t" || $0 == "\n" || $0 == "\r" || $0 == "\u{0C}" })
    }

    static func lowercased(_ text: Substring) -> String {
        let bytes = text.utf8.map { byte in
            (0x41...0x5A).contains(byte) ? byte + 0x20 : byte
        }
        return String(decoding: bytes, as: UTF8.self)
    }
}

extension RawRepresentable<String> {

    var json: IETF.RFC.`8259`.Value {
        .string(self.rawValue)
    }
}
