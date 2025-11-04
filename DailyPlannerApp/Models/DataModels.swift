import Foundation

// Represents a single item in the daily plan
struct PlanItem: Identifiable {
    let id = UUID()
    var time: String
    var description: String
    var location: String
    var travelTime: String?
}

// Represents the entire daily plan
struct DailyPlan {
    var items: [PlanItem]
}
