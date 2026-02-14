//
//  HabitTrackerApp.swift
//  HabitTracker
//
import SwiftUI

@main
struct HabitTrackerApp: App {
    @StateObject private var habitViewModel = HabitViewModel()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(habitViewModel)
        }
    }
}
