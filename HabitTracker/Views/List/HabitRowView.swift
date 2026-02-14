//
//  HabitRowView.swift
//  HabitTracker
//

import SwiftUI

struct HabitRowView: View {
    let habit: Habit
    
    var body: some View {
        HStack {
            Image(systemName: habit.type.icon)
                .foregroundColor(.blue)
                .frame(width: 30)
            
            VStack(alignment: .leading) {
                Text(habit.type.rawValue)
                    .font(.headline)
                Text("\(habit.streakCount) day streak")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            if habit.isCompleted {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            }
            
            if habit.reminderEnabled {
                Image(systemName: "bell.fill")
                    .font(.caption)
                    .foregroundColor(.blue)
            }
        }
        .padding(.vertical, 4)
    }
}
