public import IETF_RFC_8259
public import W3C

extension W3C.Appmanifest {

    @frozen public enum Error: Swift.Error, Equatable {

        case json(IETF.RFC.`8259`.Error)

        case notObject
    }
}

extension W3C.Appmanifest.Error: Swift.Hashable {}
