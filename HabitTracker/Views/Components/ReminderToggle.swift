//
//  ReminderToggle.swift
//  HabitTracker
//

import SwiftUI

struct ReminderToggle: View {
    @Binding var isEnabled: Bool
    @Binding var reminderTime: Date
    var onToggle: ((Bool) -> Void)?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Toggle("Enable Reminder", isOn: $isEnabled)
                .onChange(of: isEnabled) { newValue in
                    onToggle?(newValue)
                }
            
            if isEnabled {
                HStack {
                    Image(systemName: "clock")
                        .foregroundColor(.blue)
                    DatePicker("Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
                .padding(.leading)
            }
        }
    }
}
