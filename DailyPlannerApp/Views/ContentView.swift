import SwiftUI

struct ContentView: View {
    @State private var userInput = "Bu sabah uskudardaki evimden kartaldakı bır toplantıya gıdecegım sonrasında kadıkoyde bır pızza yemek ıstıyorum ama en az 4 puanlık bır yer olsun sonrasında da avrupa yakasında bır eglence kulubunde iyi kokteylı olan bır yere gıtmek ıstıyorum."
    @State private var dailyPlan: DailyPlan?
    private let planGenerator = PlanGeneratorService()

    var body: some View {
        NavigationView {
            VStack {
                Text("Günlük Rutininizi Yazın")
                    .font(.headline)

                TextEditor(text: $userInput)
                    .frame(height: 150)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )

                Button(action: {
                    self.dailyPlan = planGenerator.generatePlan(from: userInput)
                }) {
                    Text("Plan Oluştur")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding(.top)

                if let plan = dailyPlan {
                    List(plan.items) { item in
                        VStack(alignment: .leading) {
                            Text(item.time)
                                .font(.headline)
                            Text(item.description)
                                .font(.body)
                            Text(item.location)
                                .font(.subheadline)
                            if let travelTime = item.travelTime {
                                Text("Yolculuk Süresi: \(travelTime)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                } else {
                    Spacer()
                    Text("Henüz bir plan oluşturulmadı.")
                        .foregroundColor(.gray)
                    Spacer()
                }
            }
            .padding()
            .navigationTitle("Günlük Planlayıcı")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
