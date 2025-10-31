import Foundation
import SwiftData

@Model
final class MoodEntry {
    var id: UUID
    var mood: Mood
    var note: String?
    var date: Date
    
    var emoji: String {
        mood.emoji
    }
    
    init(mood: Mood, note: String? = nil) {
        self.id = UUID()
        self.mood = mood
        self.note = note
        self.date = Date()
    }
}

enum Mood: String, Codable, CaseIterable {
    case terrible = "Terrible"
    case bad = "Bad"
    case neutral = "Neutral"
    case good = "Good"
    case amazing = "Amazing"
    
    var emoji: String {
        switch self {
        case .terrible: return "😢"
        case .bad: return "😕"
        case .neutral: return "😐"
        case .good: return "😊"
        case .amazing: return "🤩"
        }
    }
    
    var value: Int {
        switch self {
        case .terrible: return 1
        case .bad: return 2
        case .neutral: return 3
        case .good: return 4
        case .amazing: return 5
        }
    }
}
