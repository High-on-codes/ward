# Ward

A zero-setup security linter for Swift and Xcode projects. It finds common security mistakes and shows you the exact fix.

> **Status: early development.** Nothing works yet. Ward is being built one milestone at a time.

## Promises

- Works offline. Ward never sends anything over the network and has no telemetry.
- Ward parses your code. It never compiles or runs it.
- Secrets it finds are redacted in every output format.
- It uses only Apple-maintained dependencies: `swift-syntax` and `swift-argument-parser`.

## Build from source

Requires Swift 5.9 or newer. The first build compiles swift-syntax and can take a few minutes.

```bash
swift build -c release
.build/release/ward --version
```

## Limitations

If Ward finds nothing, your app is not necessarily secure. Ward checks a specific list of common mistakes.

## License

MIT
