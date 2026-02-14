//
//  HabitViewModel.swift
//  HabitTracker
//

import Foundation
import SwiftUI
import Combine

class HabitViewModel: ObservableObject {
    @Published var habits: [Habit] = []
    @Published var habitEntries: [Habit] = []
    @Published var selectedDate = Date()
    
    init() {
        loadHabits()
        if habits.isEmpty {
            createDefaultHabits()
        }
    }
    
    // MARK: - Create
    func addHabit(type: HabitType, reminderTime: Date? = nil, reminderEnabled: Bool = false, notes: String) {
        let newHabit = Habit(
            type: type,
            reminderTime: reminderTime,
            reminderEnabled: reminderEnabled,
            notes: notes
        )
        habits.append(newHabit)
        saveHabits()
    }
    
    // MARK: - Read
    func getHabit(by id: UUID) -> Habit? {
        return habits.first { $0.id == id }
    }
    
    func getTodaysEntries() -> [Habit] {
        let calendar = Calendar.current
        return habitEntries.filter { entry in
            entry.lastCompletedDate != nil && calendar.isDate(entry.lastCompletedDate!, inSameDayAs: selectedDate)
        }
    }
    
    func getStreakCount(for habitId: UUID) -> Int {
        return habits.first { $0.id == habitId }?.streakCount ?? 0
    }
    
    // MARK: - Update
    func updateHabit(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits[index] = habit
            saveHabits()
        }
    }
    
    func toggleHabitCompletion(_ habitId: UUID) {
        if let index = habits.firstIndex(where: { $0.id == habitId }) {
            habits[index].toggleCompletion()
//            
//            let entry = Habit(
//                habitId: habitId,
//                value: habits[index].type.targetValue,
//                isCompleted: habits[index].isCompleted
//            )
//            habitEntries.append(entry)
            saveHabits()
        }
    }
    
    // MARK: - Delete
    func deleteHabit(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
        saveHabits()
    }
    
    func deleteHabit(_ habit: Habit) {
        habits.removeAll { $0.id == habit.id }
        habitEntries.removeAll { $0.id == habit.id }
        saveHabits()
    }
    
    // MARK: - Private Methods
    private func createDefaultHabits() {
        for type in HabitType.allCases {
            addHabit(type: type, reminderTime: nil, reminderEnabled: false, notes: "")
        }
    }
    
    private func saveHabits() {
        // In a real app, you'd save to UserDefaults or SwiftData
        if let encoded = try? JSONEncoder().encode(habits) {
            UserDefaults.standard.set(encoded, forKey: "habits")
        }
    }
    
    private func loadHabits() {
        if let data = UserDefaults.standard.data(forKey: "habits"),
           let decoded = try? JSONDecoder().decode([Habit].self, from: data) {
            habits = decoded
        }
    }
}
