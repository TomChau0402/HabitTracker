import SwiftUI

struct HabitListView: View {
    @EnvironmentObject var habitViewModel: HabitViewModel
    @State private var showingForm = false
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        List {
            ForEach(habitViewModel.habits) { habit in
                NavigationLink(destination: HabitDetailView(habit: habit)) {
                    HabitRowView(habit: habit)
                }
            }
            .onDelete(perform: habitViewModel.deleteHabit)
        }
        .navigationTitle("All Habits")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingForm = true }) {
                    Image(systemName: "plus")
                }
            }
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Done") {
                    dismiss()
                }
            }
        }
        .sheet(isPresented: $showingForm) {
            HabitFormView()
        }
    }
}
