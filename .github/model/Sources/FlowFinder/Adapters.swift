import Foundation
// Isolate dependencies that are unrelated to persistence/decoding in this harness.
enum FFDebug { static func log(_ message: String) { print(message) } }
enum FFToolTabID: String { case stub; var title: String { rawValue } }
