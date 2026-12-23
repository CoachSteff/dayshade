// mode: sets the guest display to 1920x1080 points at Retina (3840x2160 pixels).
// Restart the VM afterwards: its VNC server does not survive a change of mode.
import CoreGraphics
let d = CGMainDisplayID()
let ms = CGDisplayCopyAllDisplayModes(d, [kCGDisplayShowDuplicateLowResolutionModes: true] as CFDictionary) as! [CGDisplayMode]
for m in ms { print(m.width, m.height, m.pixelWidth, m.pixelHeight, m.refreshRate) }
if let m = ms.first(where: { $0.width == 1920 && $0.height == 1080 && $0.pixelWidth == 3840 }) {
    var c: CGDisplayConfigRef?; CGBeginDisplayConfiguration(&c); CGConfigureDisplayWithDisplayMode(c, d, m, nil)
    print("set", CGCompleteDisplayConfiguration(c, .permanently).rawValue)
}
