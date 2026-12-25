#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_Appmanifest

    extension Allocations {
        @Test
        func `W3C.Appmanifest.Icon.value keeps the members of its object`() throws {
            let icon = try W3C.Appmanifest.Icon(src: .init("/icon.svg"))
            // CEILING: an icon always has a src, so its JSON object keeps an array of members.
            Self.record("W3C.Appmanifest.Icon.value", expected: 1) { Benchmark.consume(icon.value) }
        }
    }
#endif
