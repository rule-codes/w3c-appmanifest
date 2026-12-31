# w3c-appmanifest

An independent implementation of W3C Appmanifest. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you need to write or read a web application manifest, the JSON file that the W3C Web Application Manifest defines.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-appmanifest", branch: "main")`
- `.product(name: "W3C Appmanifest", package: "w3c-appmanifest")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `W3C Appmanifest` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_Appmanifest

- `W3C.Appmanifest` (struct)
- `W3C.Appmanifest.Direction` (enum)
- `W3C.Appmanifest.Display` (enum)
- `W3C.Appmanifest.Error` (enum)
- `W3C.Appmanifest.Icon` (struct)
- `W3C.Appmanifest.Icon.Purpose` (enum)
- `W3C.Appmanifest.Icon.Size` (enum)
- `W3C.Appmanifest.Orientation` (enum)
