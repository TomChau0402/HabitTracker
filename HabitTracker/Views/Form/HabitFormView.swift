//
//  HabitFormView.swift
//  HabitTracker
//

import SwiftUI

struct HabitFormView: View {
    @EnvironmentObject var habitViewModel: HabitViewModel
    @Environment(\.dismiss) var dismiss
    
    var existingHabit: Habit?
    
    @State private var selectedType: HabitType = .focusedWork
    @State private var reminderEnabled = false
    @State private var reminderTime = Date()
    @State private var notes = ""
    @State private var showingDeleteAlert = false
    
    init(existingHabit: Habit? = nil) {
        self.existingHabit = existingHabit
        _selectedType = State(initialValue: existingHabit?.type ?? .focusedWork)
        _reminderEnabled = State(initialValue: existingHabit?.reminderEnabled ?? false)
        _reminderTime = State(initialValue: existingHabit?.reminderTime ?? Date())
        _notes = State(initialValue: existingHabit?.notes ?? "")
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Habit Details")) {
                    Picker("Habit Type", selection: $selectedType) {
                        ForEach(HabitType.allCases) { type in
                            Label(type.rawValue, systemImage: type.icon)
                                .tag(type)
                        }
                    }
                    
                    HStack {
                        Text("Target")
                        Spacer()
                        Text("\(selectedType.targetValue, specifier: "%.1f") \(selectedType.unit)")
                            .foregroundColor(.gray)
                    }
                }
                
                Section(header: Text("Reminder")) {
                    Toggle("Enable Reminder", isOn: $reminderEnabled)
                    
                    if reminderEnabled {
                        DatePicker("Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                    }
                }
                
                Section(header: Text("Notes")) {
                    TextEditor(text: $notes)
                        .frame(height: 100)
                }
                
                if existingHabit != nil {
                    Section {
                        Button(role: .destructive) {
                            showingDeleteAlert = true
                        } label: {
                            HStack {
                                Spacer()
                                Text("Delete Habit")
                                Spacer()
                            }
                        }
                    }
                }
            }
            .navigationTitle(existingHabit == nil ? "New Habit" : "Edit Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveHabit()
                    }
                    .disabled(selectedType.rawValue.isEmpty)
                }
            }
            .alert("Delete Habit", isPresented: $showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    if let habit = existingHabit {
                        habitViewModel.deleteHabit(habit)
                    }
                    dismiss()
                }
            } message: {
                Text("Are you sure you want to delete this habit? This action cannot be undone.")
            }
        }
    }
    
    private func saveHabit() {
        if var existingHabit = existingHabit {
            // Update existing habit
            existingHabit.type = selectedType
            existingHabit.reminderEnabled = reminderEnabled
            existingHabit.reminderTime = reminderEnabled ? reminderTime : nil
            existingHabit.notes = notes.isEmpty ? "" : notes
            habitViewModel.updateHabit(existingHabit)
        } else {
            // Create new habit
            habitViewModel.addHabit(
                type: selectedType,
                reminderTime: reminderEnabled ? reminderTime : nil,
                reminderEnabled: reminderEnabled,
                notes: notes
            )
        }
        dismiss()
    }
}
