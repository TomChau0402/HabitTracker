
import Foundation
import Combine

struct Habit: Identifiable, Codable {
    var id = UUID()
    var type: HabitType
    var isCompleted: Bool = false
    var streakCount: Int = 0
    var lastCompletedDate: Date?
    var reminderTime: Date?
    var reminderEnabled: Bool = false
    var notes: String
    
    init(type: HabitType,reminderTime: Date?, reminderEnabled: Bool, notes: String) {
        self.type = type
        self.isCompleted = false
        self.reminderTime = reminderTime
        self.reminderEnabled = reminderEnabled
        self.notes = notes
    }
    
    mutating func toggleCompletion() {
        isCompleted.toggle()
        if isCompleted {
            lastCompletedDate = Date()
            streakCount += 1
        } else {
            streakCount = max(0, streakCount - 1)
        }
    }
}
