import SwiftUI
import SwiftData
import Charts

@main
struct MoodApp: App {
    var body: some Scene {
        WindowGroup {
            MoodDashboard()
        }
        .modelContainer(for: MoodEntry.self)
    }
}

struct MoodDashboard: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \MoodEntry.date, order: .reverse) private var entries: [MoodEntry]
    @State private var showAddMood = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Today's Mood
                    TodayMoodCard(entries: entries)
                    
                    // Weekly Chart
                    WeeklyMoodChart(entries: entries)
                    
                    // Recent Entries
                    RecentEntriesSection(entries: Array(entries.prefix(5)))
                }
                .padding()
            }
            .navigationTitle("😊 Mood Tracker")
            .toolbar {
                Button("Add", systemImage: "plus.circle.fill") {
                    showAddMood = true
                }
            }
            .sheet(isPresented: $showAddMood) {
                AddMoodView()
            }
        }
    }
}

struct TodayMoodCard: View {
    let entries: [MoodEntry]
    
    var todayMood: MoodEntry? {
        entries.first { Calendar.current.isDateInToday($0.date) }
    }
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Today's Mood")
                .font(.headline)
            
            if let mood = todayMood {
                Text(mood.emoji)
                    .font(.system(size: 80))
                Text(mood.mood.rawValue)
                    .font(.title2.bold())
                if let note = mood.note {
                    Text(note)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            } else {
                Text("🤔")
                    .font(.system(size: 80))
                Text("How are you feeling?")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.blue.opacity(0.1))
        .cornerRadius(16)
    }
}

struct WeeklyMoodChart: View {
    let entries: [MoodEntry]
    
    var weekData: [MoodData] {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        
        return entries
            .filter { $0.date >= weekAgo }
            .map { MoodData(date: $0.date, value: $0.mood.value) }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("This Week")
                .font(.headline)
            
            Chart(weekData) { data in
                LineMark(
                    x: .value("Day", data.date, unit: .day),
                    y: .value("Mood", data.value)
                )
                .foregroundStyle(.blue.gradient)
                
                PointMark(
                    x: .value("Day", data.date, unit: .day),
                    y: .value("Mood", data.value)
                )
                .foregroundStyle(.blue)
            }
            .frame(height: 200)
            .chartYScale(domain: 1...5)
            .chartYAxis {
                AxisMarks(values: [1, 2, 3, 4, 5]) { value in
                    AxisValueLabel {
                        if let intValue = value.as(Int.self) {
                            Text(Mood.allCases[intValue - 1].emoji)
                        }
                    }
                }
            }
        }
        .padding()
        .background(.white)
        .cornerRadius(16)
        .shadow(radius: 2)
    }
}

struct RecentEntriesSection: View {
    let entries: [MoodEntry]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent")
                .font(.headline)
            
            ForEach(entries) { entry in
                HStack {
                    Text(entry.emoji)
                        .font(.title)
                    VStack(alignment: .leading) {
                        Text(entry.mood.rawValue)
                            .font(.headline)
                        Text(entry.date, style: .relative)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding()
                .background(.white)
                .cornerRadius(12)
                .shadow(radius: 1)
            }
        }
    }
}

struct AddMoodView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var selectedMood: Mood = .neutral
    @State private var note = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("How are you feeling?") {
                    Picker("Mood", selection: $selectedMood) {
                        ForEach(Mood.allCases, id: \.self) { mood in
                            HStack {
                                Text(mood.emoji)
                                Text(mood.rawValue)
                            }
                            .tag(mood)
                        }
                    }
                    .pickerStyle(.wheel)
                }
                
                Section("Note (Optional)") {
                    TextField("What's on your mind?", text: $note, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add Mood")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button("Save") {
                        save()
                    }
                }
            }
        }
    }
    
    private func save() {
        let entry = MoodEntry(mood: selectedMood, note: note.isEmpty ? nil : note)
        context.insert(entry)
        dismiss()
    }
}

struct MoodData: Identifiable {
    let id = UUID()
    let date: Date
    let value: Int
}
