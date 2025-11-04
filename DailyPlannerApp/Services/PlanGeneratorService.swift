import Foundation

class PlanGeneratorService {

    // This function will eventually use NLP and APIs to generate a plan.
    // For now, it returns a mock plan based on the example text.
    func generatePlan(from text: String) -> DailyPlan {

        // TODO: Implement Natural Language Processing (NLP) to extract entities (locations, activities, ratings).

        // TODO: Integrate with a Places API (like Google Places) to find venues.

        // TODO: Integrate with a Directions API (like Google Directions) to calculate travel times.

        // Mock data based on the user's example:
        let item1 = PlanItem(
            time: "09:00",
            description: "Toplantı",
            location: "Kartal",
            travelTime: "Yaklaşık 45 dakika"
        )

        let item2 = PlanItem(
            time: "12:30",
            description: "Pizza ye",
            location: "Kadıköy'de 4+ puanlı bir pizzacı",
            travelTime: "Yaklaşık 30 dakika"
        )

        let item3 = PlanItem(
            time: "19:00",
            description: "İyi kokteylleri olan bir eğlence kulübüne git",
            location: "Avrupa Yakası'nda bir mekan",
            travelTime: "Yaklaşık 1 saat"
        )

        return DailyPlan(items: [item1, item2, item3])
    }
}
