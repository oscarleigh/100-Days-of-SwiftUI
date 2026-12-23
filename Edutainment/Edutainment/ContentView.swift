import SwiftUI

struct ContentView: View {
    
    @State private var table = 6
    @State private var numberOfQuestions = 10
    @State private var questionChoices = [5, 10, 20]
    @State private var questionsGenerated = false
    
    func generateQuestions() {
        questionsGenerated = true
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Times Table to test") {
                    Stepper("\(table) times table", value: $table, in: 2...12)
                }
                
                Section("Number of Questions") {
                    Picker("Number of Questions", selection: $numberOfQuestions) {
                        ForEach(questionChoices, id: \.self) {
                            Text("\($0)")
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Button {
                    generateQuestions()
                } label: {
                    Text("Generate Questions")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.glassProminent)
                .listRowBackground(Color.clear)
                .padding(.horizontal, 75)
                
                if questionsGenerated {
                    Section("Questions") {
                        
                        
                    }
                }
            }
            .navigationTitle("Edutainment")
        }
        
    }
}

#Preview {
    ContentView()
}
