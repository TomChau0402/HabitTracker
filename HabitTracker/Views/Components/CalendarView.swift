//
//  CalendarView.swift
//  HabitTracker
//

import SwiftUI

struct CalendarView: View {
    let habit: Habit
    @EnvironmentObject var habitViewModel: HabitViewModel
    @State private var currentDate = Date()
    
    let calendar = Calendar.current
    let daysInWeek = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    
    var body: some View {
        VStack {
            // Month header
            HStack {
                Button(action: previousMonth) {
                    Image(systemName: "chevron.left")
                }
                
                Spacer()
                
                Text(monthYearString)
                    .font(.headline)
                
                Spacer()
                
                Button(action: nextMonth) {
                    Image(systemName: "chevron.right")
                }
            }
            .padding(.horizontal)
            
            // Day headers
            HStack {
                ForEach(daysInWeek, id: \.self) { day in
                    Text(day)
                        .font(.caption)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.gray)
                }
            }
            .padding(.top, 5)
            
            // Calendar grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 10) {
                ForEach(daysInMonth, id: \.self) { date in
                    if let date = date {
                        DayCell(date: date, habit: habit)
                    } else {
                        Text("")
                            .frame(height: 40)
                    }
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
        .padding(.horizontal)
    }
    
    var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: currentDate)
    }
    
    var daysInMonth: [Date?] {
        guard let range = calendar.range(of: .day, in: .month, for: currentDate),
              let firstDay = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate)) else {
            return []
        }
        
        let firstWeekday = calendar.component(.weekday, from: firstDay) - 1
        let numberOfDays = range.count
        
        var days: [Date?] = Array(repeating: nil, count: firstWeekday)
        
        for day in 1...numberOfDays {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstDay) {
                days.append(date)
            }
        }
        
        return days
    }
    
    func previousMonth() {
        if let newDate = calendar.date(byAdding: .month, value: -1, to: currentDate) {
            currentDate = newDate
        }
    }
    
    func nextMonth() {
        if let newDate = calendar.date(byAdding: .month, value: 1, to: currentDate) {
            currentDate = newDate
        }
    }
}

struct DayCell: View {
    let date: Date
    let habit: Habit
    @EnvironmentObject var habitViewModel: HabitViewModel
    
    var isCompleted: Bool {
        let entries = habitViewModel.habitEntries.filter { entry in
            entry.id == habit.id
        }
        return entries.first?.isCompleted ?? false
    }
    
    var body: some View {
        Text("\(Calendar.current.component(.day, from: date))")
            .font(.caption)
            .frame(height: 40)
            .frame(maxWidth: .infinity)
            .background(isCompleted ? Color.green.opacity(0.3) : Color.clear)
            .cornerRadius(20)
            .overlay(
                Circle()
                    .stroke(isCompleted ? Color.green : Color.clear, lineWidth: 1)
            )
    }
}
