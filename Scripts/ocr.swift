import Foundation
import Vision
import AppKit

let path = CommandLine.arguments[1]
guard let image = NSImage(contentsOfFile: path),
      let cg = image.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
    fputs("cannot load image\n", stderr)
    exit(1)
}
let request = VNRecognizeTextRequest()
request.recognitionLevel = .accurate
request.usesLanguageCorrection = false
let handler = VNImageRequestHandler(cgImage: cg)
try handler.perform([request])
let rows = (request.results ?? []).compactMap { obs -> (CGFloat, CGFloat, String)? in
    guard let candidate = obs.topCandidates(1).first else { return nil }
    return (obs.boundingBox.midY, obs.boundingBox.minX, candidate.string)
}.sorted { $0.0 > $1.0 }
for (y, x, text) in rows {
    print(String(format: "%.3f %.3f  %@", y, x, text))
}
