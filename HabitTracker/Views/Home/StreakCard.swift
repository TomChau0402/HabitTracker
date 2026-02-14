//
//  StreakCard.swift
//  HabitTracker
//

import SwiftUI

struct StreakCard: View {
    let habit: Habit
    @EnvironmentObject var habitViewModel: HabitViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: habit.type.icon)
                    .foregroundColor(.blue)
                Text(habit.type.rawValue)
                    .font(.subheadline)
                    .lineLimit(1)
                Spacer()
            }
            
            Text("\(habit.streakCount)")
                .font(.title)
                .fontWeight(.bold)
                + Text(" day streak")
                .font(.caption)
                .foregroundColor(.gray)
            
            ProgressView(value: habit.isCompleted ? 1.0 : 0.0)
                .tint(habit.isCompleted ? .green : .blue)
        }
        .padding()
        .frame(width: 160)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
    }
}
