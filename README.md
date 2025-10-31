# 😊 Mood Tracker

Learn SwiftUI Charts + SwiftData by tracking your daily mood!

## 🎯 What You'll Learn

### SwiftUI Charts
- ✅ LineMark for trends
- ✅ PointMark for data points
- ✅ Custom Y-axis with emojis
- ✅ Date-based X-axis
- ✅ Gradients and styling

### SwiftData
- ✅ Query with sorting
- ✅ Date filtering
- ✅ Enum persistence
- ✅ Optional properties

### UI Patterns
- ✅ Dashboard layout
- ✅ Cards and sections
- ✅ Form with Picker
- ✅ Relative dates

## 🚀 Features

- Track daily mood with emojis
- Beautiful weekly chart
- Add optional notes
- See trends over time
- Clean, modern UI

## 📖 Step-by-Step Tutorial

### Step 1: Model (5 min)
```swift
@Model
final class MoodEntry {
    var mood: Mood
    var date: Date
}

enum Mood: String, Codable {
    case terrible, bad, neutral, good, amazing
}
```

**Learn**: Enums in SwiftData models

### Step 2: Chart (15 min)
```swift
Chart(weekData) { data in
    LineMark(
        x: .value("Day", data.date),
        y: .value("Mood", data.value)
    )
}
```

**Learn**: Swift Charts basics

### Step 3: Dashboard (15 min)
```swift
ScrollView {
    TodayMoodCard()
    WeeklyMoodChart()
    RecentEntriesSection()
}
```

**Learn**: Composing views

### Step 4: Add Entry (10 min)
```swift
Picker("Mood", selection: $selectedMood) {
    ForEach(Mood.allCases) { mood in
        Text(mood.emoji)
    }
}
```

**Learn**: Forms and Pickers

**Total Time**: 45 minutes

## 🎨 Customization Ideas

### Beginner
- Add more moods
- Change colors
- Add animations

### Intermediate
- Export to CSV
- Notifications reminder
- Mood patterns

### Advanced
- HealthKit integration
- ML mood prediction
- Share with therapist

## 🏆 Challenge

Build these features:
1. 📊 Monthly view
2. 🏷️ Mood categories
3. 📸 Add photos
4. 🎯 Mood goals
5. 📈 Insights page

## 📚 Concepts Covered

- Swift Charts (LineMark, PointMark)
- SwiftData queries and filtering
- Date manipulation
- Enum with associated values
- Dashboard UI patterns
- Form handling

## 💡 Real-World Applications

This pattern works for:
- Habit tracking
- Fitness logging
- Expense tracking
- Study time
- Sleep quality

## 🎓 Next Steps

After completing this:
- Try [Habit Tracker](../habit-tracker)
- Build [Fitness Logger](../fitness-logger)
- Create your own tracker!

---

**Track your mood. Understand yourself.** 😊
