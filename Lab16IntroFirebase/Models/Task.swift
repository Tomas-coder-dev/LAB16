import Foundation

struct Task: Identifiable, Codable {
    var id: String = UUID().uuidString
    var task: String
}
