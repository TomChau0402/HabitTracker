import Foundation

enum HabitType: String, CaseIterable, Identifiable, Codable {
    case focusedWork = "Focused Work"
    case water = "Water Intake"
    case mindfulness = "Mindfulness"
    case reading = "Reading"
    case dailyWalk = "Daily Walk"
    case screenOff = "Screen Off"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .focusedWork: return "timer"
        case .water: return "drop.fill"
        case .mindfulness: return "brain.head.profile"
        case .reading: return "book.fill"
        case .dailyWalk: return "figure.walk"
        case .screenOff: return "moon.fill"
        }
    }
    
    var unit: String {
        switch self {
        case .focusedWork: return "minutes"
        case .water: return "liters"
        case .mindfulness: return "minutes"
        case .reading: return "minutes"
        case .dailyWalk: return "walk"
        case .screenOff: return "time"
        }
    }
    
    var targetValue: Double {
        switch self {
        case .focusedWork: return 30
        case .water: return 2.0
        case .mindfulness: return 10
        case .reading: return 20
        case .dailyWalk: return 1
        case .screenOff: return 22.5 // 10:30 PM = 22.5
        }
    }
}


