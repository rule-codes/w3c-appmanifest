import Testing
import W3C_Appmanifest

enum `W3C.Appmanifest Tests` {}

extension `W3C.Appmanifest Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `W3C.Appmanifest Tests` {

    static func parse(_ text: String) throws(W3C.Appmanifest.Error) -> W3C.Appmanifest {
        try W3C.Appmanifest.parse([Byte](utf8: text))
    }

    static func text(_ manifest: W3C.Appmanifest) -> String {
        String(decoding: W3C.Appmanifest.serialize(manifest), as: UTF8.self)
    }

    static func uri(_ text: String) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
        try IETF.RFC.`3986`.URI(text)
    }

    static func tag(_ text: String) throws(IETF.RFC.`5646`.Error) -> IETF.RFC.`5646`.Tag {
        try IETF.RFC.`5646`.Tag(text)
    }

    static func manifest(lang: IETF.RFC.`5646`.Tag) throws(IETF.RFC.`3986`.Error) -> W3C.Appmanifest {
        try W3C.Appmanifest(
            name: "Example App",
            shortName: "Example",
            description: "An example.",
            id: uri("/"),
            startURL: uri("/?source=pwa"),
            scope: uri("/"),
            display: .standalone,
            orientation: .portraitPrimary,
            icons: [
                .init(src: uri("/icon-192.png"), sizes: [.pixels(width: 192, height: 192)], type: "image/png"),
                .init(
                    src: uri("/icon.svg"),
                    sizes: [.any, .pixels(width: 512, height: 512)],
                    type: "image/svg+xml",
                    purpose: [.any, .maskable]
                ),
            ],
            themeColor: "#336699",
            backgroundColor: "white",
            lang: lang,
            dir: .ltr
        )
    }

    static let json =
        #"{"name":"Example App","short_name":"Example","description":"An example.","id":"/","#
        + #""start_url":"/?source=pwa","scope":"/","display":"standalone","orientation":"portrait-primary","#
        + #""icons":[{"src":"/icon-192.png","sizes":"192x192","type":"image/png"},"#
        + #"{"src":"/icon.svg","sizes":"any 512x512","type":"image/svg+xml","purpose":"any maskable"}],"#
        + ##""theme_color":"#336699","background_color":"white","lang":"en-US","dir":"ltr"}"##
}

extension `W3C.Appmanifest Tests`.Test.Unit {

    @Test
    func `a manifest with icons encodes to the expected JSON`() throws {
        let manifest = try `W3C.Appmanifest Tests`.manifest(lang: `W3C.Appmanifest Tests`.tag("en-US"))
        #expect(`W3C.Appmanifest Tests`.text(manifest) == `W3C.Appmanifest Tests`.json)
    }

    @Test
    func `the encoded JSON decodes back to the same manifest`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(`W3C.Appmanifest Tests`.json)
        let expected = try `W3C.Appmanifest Tests`.manifest(lang: `W3C.Appmanifest Tests`.tag("en-US"))
        #expect(decoded == expected)
    }

    @Test
    func `unknown members are ignored when decoding`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(
            #"{"name":"App","shortcuts":[{"name":"x","url":"/x"}],"x-custom":{"a":1},"#
                + #""icons":[{"src":"/a.png","label":"ignored","sizes":"48x48"}],"categories":["games"]}"#
        )
        let icon = W3C.Appmanifest.Icon(
            src: try `W3C.Appmanifest Tests`.uri("/a.png"),
            sizes: [.pixels(width: 48, height: 48)]
        )
        #expect(decoded == W3C.Appmanifest(name: "App", icons: [icon]))
    }

    @Test
    func `an empty manifest encodes as an empty object`() {
        #expect(`W3C.Appmanifest Tests`.text(W3C.Appmanifest()) == "{}")
    }

    @Test
    func `the media type is application manifest json`() {
        #expect(W3C.Appmanifest.mediaType == IETF.RFC.`9110`.MediaType("application", "manifest+json"))
        #expect(W3C.Appmanifest.mediaType.description == "application/manifest+json")
    }
}

extension `W3C.Appmanifest Tests`.Test.`Edge Case` {

    @Test
    func `members with the wrong type or an unknown keyword are absent`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(
            #"{"name":42,"display":"kiosk","orientation":true,"dir":"RTL","icons":"no","theme_color":null}"#
        )
        #expect(decoded == W3C.Appmanifest(dir: .rtl))
    }

    @Test
    func `icons without src or with no known purpose are dropped`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(
            #"{"icons":[{"sizes":"48x48"},{"src":"/a.png","purpose":"badge"},"#
                + #"{"src":"/b.png","purpose":"Maskable badge maskable","sizes":"048x48 16X16 any big"}]}"#
        )
        let icon = W3C.Appmanifest.Icon(
            src: try `W3C.Appmanifest Tests`.uri("/b.png"),
            sizes: [.pixels(width: 16, height: 16), .any],
            purpose: [.maskable]
        )
        #expect(decoded.icons == [icon])
    }

    @Test
    func `URL members that are not valid URI references are absent`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(
            #"{"start_url":"/caf\u00e9","scope":"100%off","id":"/","icons":[{"src":"/a b.png"},{"src":"/c.png"}]}"#
        )
        let expected = W3C.Appmanifest(
            id: try `W3C.Appmanifest Tests`.uri("/"),
            icons: [.init(src: try `W3C.Appmanifest Tests`.uri("/c.png"))]
        )
        #expect(decoded == expected)
    }

    @Test
    func `a lang that is not a valid language tag is absent`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(#"{"name":"App","lang":"en_US!"}"#)
        #expect(decoded == W3C.Appmanifest(name: "App"))
    }

    @Test
    func `a lang is kept as the tag it parses to`() throws {
        let decoded = try `W3C.Appmanifest Tests`.parse(#"{"lang":"en-us"}"#)
        #expect(decoded.lang == (try `W3C.Appmanifest Tests`.tag("en-US")))
        #expect(`W3C.Appmanifest Tests`.text(decoded) == #"{"lang":"en-US"}"#)
    }

    @Test
    func `text that is not a JSON object fails`() {
        #expect(throws: W3C.Appmanifest.Error.notObject) {
            try `W3C.Appmanifest Tests`.parse("[]")
        }
        #expect {
            try `W3C.Appmanifest Tests`.parse("{")
        } throws: { error in
            guard case .json = error as? W3C.Appmanifest.Error else { return false }
            return true
        }
    }
}
