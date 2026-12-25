import Foundation
import CoreGraphics

let options: CGWindowListOption = [.optionAll, .excludeDesktopElements]
guard let info = CGWindowListCopyWindowInfo(options, kCGNullWindowID) as? [[String: Any]] else { exit(1) }
for w in info {
    let owner = w[kCGWindowOwnerName as String] as? String ?? ""
    let name = w[kCGWindowName as String] as? String ?? ""
    let pid = w[kCGWindowOwnerPID as String] as? Int ?? 0
    if owner.lowercased().contains("4d") || name.lowercased().contains("stemwise") {
        let id = w[kCGWindowNumber as String] as? Int ?? 0
        let layer = w[kCGWindowLayer as String] as? Int ?? 0
        let bounds = w[kCGWindowBounds as String] as? [String: Any] ?? [:]
        print("\(pid)\t\(id)\t\(layer)\t\(owner)\t\(name)\t\(bounds)")
    }
}
