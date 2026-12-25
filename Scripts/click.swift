import Foundation
import AppKit
import CoreGraphics

let args = CommandLine.arguments
guard args.count >= 4, let pid = pid_t(args[1]), let x = Double(args[2]), let y = Double(args[3]) else {
    fputs("usage: click.swift PID X Y [count] [interval]\n", stderr); exit(1)
}
let count = args.count > 4 ? (Int(args[4]) ?? 1) : 1
let interval = args.count > 5 ? (Double(args[5]) ?? 0.5) : 0.5
if let app = NSRunningApplication(processIdentifier: pid) {
    app.activate(options: [.activateAllWindows])
    usleep(400_000)
}
let point = CGPoint(x: x, y: y)
for i in 0..<count {
    if let down = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: point, mouseButton: .left),
       let up = CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: point, mouseButton: .left) {
        down.post(tap: .cghidEventTap)
        usleep(80_000)
        up.post(tap: .cghidEventTap)
    }
    print("clicked \(i+1) at \(x),\(y)")
    usleep(UInt32(interval * 1_000_000))
}
