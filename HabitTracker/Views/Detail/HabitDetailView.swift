//
//  HabitDetailView.swift
//  HabitTracker
//

import SwiftUI

struct HabitDetailView: View {
    @EnvironmentObject var habitViewModel: HabitViewModel
    @Environment(\.dismiss) var dismiss
    @State var habit: Habit
    @State private var showingEditForm = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 10) {
                        Image(systemName: habit.type.icon)
                            .font(.system(size: 60))
                            .foregroundColor(.blue)
                        
                        Text(habit.type.rawValue)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text("Target: \(habit.type.targetValue, specifier: "%.1f") \(habit.type.unit)")
                            .foregroundColor(.gray)
                    }
                    .padding()
                    
                    // Stats
                    HStack(spacing: 30) {
                        StatBox(value: "\(habit.streakCount)", label: "Current Streak")
                        StatBox(value: "\(habitViewModel.habitEntries.filter { $0.id == habit.id }.count)", label: "Total Days")
                    }
                    
                    // Progress
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Today's Progress")
                            .font(.headline)
                        
                        HStack {
                            Text(habit.isCompleted ? "Completed" : "Not Started")
                                .foregroundColor(habit.isCompleted ? .green : .red)
                            
                            Spacer()
                            
                            Button(action: {
                                habit.toggleCompletion()
                                habitViewModel.updateHabit(habit)
                            }) {
                                Text(habit.isCompleted ? "Undo" : "Mark Complete")
                                    .padding(.horizontal)
                                    .padding(.vertical, 8)
                                    .background(habit.isCompleted ? Color.red : Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(15)
                    .padding(.horizontal)
                    
                    // Reminder
                    if habit.reminderEnabled, let reminderTime = habit.reminderTime {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Reminder")
                                .font(.headline)
                            
                            HStack {
                                Image(systemName: "bell.fill")
                                    .foregroundColor(.blue)
                                Text("Daily at \(reminderTime, formatter: timeFormatter)")
                                Spacer()
                                Toggle("", isOn: $habit.reminderEnabled)
                                    .labelsHidden()
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(15)
                        .padding(.horizontal)
                        .onChange(of: habit.reminderEnabled) { _ in
                            habitViewModel.updateHabit(habit)
                        }
                    }
                    
                    // Notes
                    if !habit.notes.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Notes")
                                .font(.headline)
                            Text(habit.notes)
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(15)
                        .padding(.horizontal)
                    }
                    
                    // Calendar
                    VStack(alignment: .leading) {
                        Text("History")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        CalendarView(habit: habit)
                    }
                }
                .padding(.vertical)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Edit") {
                        showingEditForm = true
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Back") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showingEditForm) {
                HabitFormView(existingHabit: habit)
            }
        }
    }
    
    var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }
}

struct StatBox: View {
    let value: String
    let label: String
    
    var body: some View {
        VStack {
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(width: 100)
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
    }
}
