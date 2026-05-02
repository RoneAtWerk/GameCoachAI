import Foundation

struct AnalysisResult: Identifiable, Codable {
    var id: String
    var gameTitle: String
    var videoName: String
    var feedback: [String]
    var date: Date
}
