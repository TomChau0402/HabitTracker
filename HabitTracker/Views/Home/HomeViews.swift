//
//  HomeViews.swift
//  HabitTracker
//

import SwiftUI
import Combine

struct HomeView: View {
    @EnvironmentObject var habitViewModel: HabitViewModel
    @State private var showingForm = false
    @State private var selectedHabit: Habit?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Today's Progress")
                                .font(.title)
                                .fontWeight(.bold)
                            Text(formattedDate)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Button(action: { showingForm = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Streak Cards
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(habitViewModel.habits) { habit in
                                StreakCard(habit: habit)
                                    .onTapGesture {
                                        selectedHabit = habit
                                    }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Today's Progress
                    TodayProgressView()
                        .padding(.horizontal)
                    
                    // Quick Actions
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Quick Actions")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                            ForEach(habitViewModel.habits) { habit in
                                Button(action: {
                                    habitViewModel.toggleHabitCompletion(habit.id)
                                }) {
                                    VStack {
                                        Image(systemName: habit.type.icon)
                                            .font(.title2)
                                        Text(habit.type.rawValue)
                                            .font(.caption)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(habit.isCompleted ? Color.green.opacity(0.3) : Color.gray.opacity(0.1))
                                    .cornerRadius(10)
                                }
                                .foregroundColor(habit.isCompleted ? .green : .primary)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingForm) {
                HabitFormView()
            }
            .sheet(item: $selectedHabit) { habit in
                HabitDetailView(habit: habit)
            }
        }
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d"
        return formatter.string(from: Date())
    }
}
