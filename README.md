# swift-webview2

Projects the WebView2 metadata (`Microsoft.Web.WebView2.Core`) for Swift, as the `WebView2Core` module, and ships the
WebView2 runtime DLLs with it.

`generate-bindings.ps1` restores the `Microsoft.Web.WebView2` package named in `projections.json`, runs the generator
over its winmd, and copies `Microsoft.Web.WebView2.Core.dll` and `WebView2Loader.dll` for x64 and arm64 to
`Sources/WebView2Core/nuget/bin/<arch>`, which `Package.swift` ships as package resources. WebView2 is consumed through
its winmd alone; no code in this package loads the DLLs. They ship for WinUI's WebView2 control, which finds them by
file name next to the app's executable: a package copies them from the resource bundle into its root, and an unpackaged
build has to copy them next to its executable.

## Workflow

1. Build the generator from the sibling checkout first (`cmake --preset release` and `cmake --build --preset release`
   in `..\swift-winrt`); the script uses that executable rather than the published SwiftWinRT package;
2. Modify the "package" and "dependencies" in projections.json as needed;
3. Modify the "include" and "exclude" in projections.json as needed;
4. Run generate-bindings.ps1 from the repo root;
5. Run swift build.
