import SwiftUI

struct ContentView: View {
    
    @State private var table = 6
    @State private var numberOfQuestions = 10
    @State private var questionChoices = [5, 10, 20]
    
    @State private var questionsGenerated = false
    @State private var questions = [Question]()
    
    func generateQuestions() {
        questions = []
        questionsGenerated = true
       
        for number in 0..<numberOfQuestions {
            var a = Int.random(in: 1...table)
            var b = Int.random(in: 1...12)
            
            questions.append(Question(text: "\(a)x\(b)", answer: a*b))
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Times Table to test") {
                    Stepper("Up to \(table) times table", value: $table, in: 2...12)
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
                .padding(.vertical, 15)
                .listRowBackground(Color.clear)
                .background(.green)
                .foregroundStyle(.white)
                .clipShape(.rect(cornerRadius: 10))
                .padding(.horizontal, 60)
            }
            .navigationTitle("Edutainment")
            .navigationDestination(isPresented: $questionsGenerated) {
                QuestionView(questions: $questions)
            }
            .navigationBarBackButtonHidden(true)
        }
        
    }
}

#Preview {
    ContentView()
}
