import AppKit
import SwiftUI

// `Dayshade --render out.png [--hour 7.5] [--dark] [--size 2560x1600] [--theme dune]` writes a single frame and exits.
// Handy for previews, and for setting a matching still as the lock-screen wallpaper.
// The options are parsed in RenderArguments.swift; bad input exits 2, an unwritable path exits 1.
func complain(_ text: String) {
    FileHandle.standardError.write((text + "\n").data(using: .utf8)!)
}

@MainActor func renderFrame(_ request: RenderRequest) {
    let state = WallState()
    state.persist = false
    state.settings.appearance = request.dark ? .dark : .light
    if let theme = request.theme { state.settings.selectTheme(theme); state.settings.scheme = "cycle" }
    state.setSystemDark(false, animated: false)
    var date = Date()
    if let h = request.hour {
        date = Calendar.current.startOfDay(for: date).addingTimeInterval(h * 3600)
    }
    let view = WallpaperView(state: state, window: WindowState(screen: NSScreen.screens.first), fixedDate: date)
        .frame(width: request.width, height: request.height)
    let renderer = ImageRenderer(content: view)
    renderer.scale = 1
    guard let cg = renderer.cgImage,
          let png = NSBitmapImageRep(cgImage: cg).representation(using: .png, properties: [:]) else {
        complain("render failed")
        exit(1)
    }
    do {
        try png.write(to: URL(fileURLWithPath: request.path))
    } catch {
        complain("Dayshade: could not write \(request.path): \(error.localizedDescription)")
        exit(1)
    }
    exit(0)
}

if let parsed = parseRenderArguments(CommandLine.arguments) {
    MainActor.assumeIsolated {
        switch parsed {
        case .failure(let error):
            complain("Dayshade: \(error.message)")
            complain(renderUsage)
            exit(2)
        case .success(let request):
            renderFrame(request)
        }
    }
}

let app = NSApplication.shared
let delegate = MainActor.assumeIsolated { AppDelegate() }
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
