import Foundation
import Vision

// A running process alone can still be stuck on the splash screen.
let screenshot = URL(fileURLWithPath: CommandLine.arguments[1])
let request = VNRecognizeTextRequest()
try VNImageRequestHandler(url: screenshot, options: [:]).perform([request])
let text = (request.results ?? []).compactMap { $0.topCandidates(1).first?.string }.joined(separator: " ").lowercased()
print(text)
guard text.contains("park for the day") || text.contains("start with your destination") else {
  print("Expected the Explore screen or first-use guide")
  exit(1)
}
