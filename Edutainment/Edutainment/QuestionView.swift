//
//  QuestionView.swift
//  Edutainment
//
//  Created by Oscar Leigh on 27/12/2026.
//

import SwiftUI

struct QuestionView: View {
    @State private var score = 0
    
    @State private var questionNumber = 0
    @State private var finalQuestion = false
    
    @State private var testComplete = false
    @FocusState private var answerFocused: Bool
    
    @Binding var questions: [Question]
    
    func gradeAnswer() {
        if questions[questionNumber].answer == questions[questionNumber].userAnswer {
            score += 1
        }
        
        if questionNumber < questions.count - 1 {
            questionNumber += 1
        } else {
            finalQuestion = true
        }
    }
    
    var body: some View {
        NavigationStack {
            Text("Question \(questionNumber+1) / \(questions.count)")
                .fontWeight(.bold)
                .padding(.bottom, 5)
            Text("Score \(score)")
                .padding(.bottom)
            
            
            Text(questions[questionNumber].text)
                .font(.largeTitle)
            
            TextField("_", value: $questions[questionNumber].userAnswer, format: .number)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.center)
                .focused($answerFocused)
            
            if !finalQuestion {
                Button {
                    gradeAnswer()
                } label: {
                    Text("Submit")
                        .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 15)
                .listRowBackground(Color.clear)
                .background(.blue)
                .foregroundStyle(.white)
                .clipShape(.rect(cornerRadius: 10))
                .padding(.horizontal, 60)
            } else {
                Button {
                    testComplete = true
                } label: {
                    Text("Go Back")
                        .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 15)
                .listRowBackground(Color.clear)
                .background(.red)
                .foregroundStyle(.white)
                .clipShape(.rect(cornerRadius: 10))
                .padding(.horizontal, 60)
            }
            
            Text("")
                .navigationDestination(isPresented:$testComplete) {
                ContentView()
            }
                .onAppear {
                    answerFocused = true
                }
            
        }
    }
}

#Preview {
    @Previewable @State var questions = [
        Question(text: "3x4", answer: 12),
        Question(text: "6x7", answer: 42),
        Question(text: "2x9", answer: 18),
        Question(text: "5x12", answer: 60),
        Question(text: "4x8", answer: 32, userAnswer: 32)
    ]

    NavigationStack {
        QuestionView(questions: $questions)
    }
}
