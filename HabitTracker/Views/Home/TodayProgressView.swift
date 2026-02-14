//
//  TodayProgressView.swift
//  HabitTracker
//

import SwiftUI

struct TodayProgressView: View {
    @EnvironmentObject var habitViewModel: HabitViewModel
    
    var completedCount: Int {
        habitViewModel.habits.filter { $0.isCompleted }.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("Daily Progress")
                    .font(.headline)
                Spacer()
                Text("\(completedCount)/\(habitViewModel.habits.count)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            ProgressView(value: Double(completedCount), total: Double(habitViewModel.habits.count))
                .tint(.blue)
                .scaleEffect(x: 1, y: 2, anchor: .center)
            
            HStack {
                ForEach(habitViewModel.habits.prefix(6)) { habit in
                    Image(systemName: habit.type.icon)
                        .foregroundColor(habit.isCompleted ? .green : .gray)
                        .font(.caption)
                }
            }
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(15)
    }
}
