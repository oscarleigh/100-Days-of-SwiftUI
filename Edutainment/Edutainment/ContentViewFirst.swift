import SwiftUI

struct ContentViewFirst: View {
    
    @State private var table = 6
    @State private var numberOfQuestions = 10
    @State private var questionChoices = [5, 10, 20]
    
    @State private var questionsGenerated = false
    @State private var questions = [Question]()
    
    @State private var score = 0
    @State private var showScore = false
    
    struct Question : Identifiable {
        let id = UUID()
        var text = ""
        var answer = 0
        var userAnswer: Int?
    }
    
    func generateQuestions() {
        questions = []
        questionsGenerated = true
        showScore = false
        for number in 0..<numberOfQuestions {
            var a = Int.random(in: 1...table)
            var b = Int.random(in: 1...12)
            
            questions.append(Question(text: "\(a)x\(b)", answer: a*b))
        }
    }
    
    func gradeAnswers() {
        score = 0
        for question in questions {
            if question.answer == question.userAnswer {
                score += 1
            }
        }
        showScore = true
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
                
                
                if questionsGenerated {
                    Section("Questions") {
                        
                        ForEach($questions) { $question in
                            HStack {
                                Text(question.text)
                                
                                TextField("_", value: $question.userAnswer, format: .number)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.trailing)
                            }
                        }
                    }
                    
                    if showScore {
                        Section {
                            Text("Score \(score)")
                        }
                    }
                    
                    Button {
                        gradeAnswers()
                    } label: {
                        Text("Submit Answers")
                            .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 15)
                    .listRowBackground(Color.clear)
                    .background(.red)
                    .foregroundStyle(.white)
                    .clipShape(.rect(cornerRadius: 10))
                    .padding(.horizontal, 60)
                }
            }
            .navigationTitle("Edutainment")
        }
        
    }
}

#Preview {
    ContentViewFirst()
}
