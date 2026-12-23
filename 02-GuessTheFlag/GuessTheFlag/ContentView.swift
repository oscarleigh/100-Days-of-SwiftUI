    //
    //  ContentView.swift
    //  GuessTheFlag
    //
    //  Created by Oscar Leigh on 02/04/2026.
    //

    import SwiftUI

    struct FlagImage: View {
        var countries : [String]
        var number : Int
        
        var body: some View {
            Image(countries[number])
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 100)
                .clipShape(.capsule)
                .shadow(radius: 10)
        }
    }

    struct Title: ViewModifier {
        func body(content: Content) -> some View {
            content
                .font(.largeTitle)
                .foregroundStyle(.blue)
                .fontWeight(.bold)
        }
    }

    extension View {
        func titleStyle() -> some View {
            modifier(Title())
        }
    }

    struct ContentView: View {
        @State private var countries: [String] = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
        @State private var correctAnswer: Int = Int.random(in: 0...2)
        
        @State private var score = 0
        @State private var highscore = 0
        @State private var scoreAlertHeading = ""
        @State private var showAlert = false
        
        @State private var rotationAmount = [0.0, 0.0, 0.0]
        @State private var opacity = [1.0, 1.0, 1.0]
        @State private var scale = [1.0, 1.0, 1.0]
        
        
        
        func chooseFlag(_ number: Int) {
            if (number == correctAnswer) {
                scoreAlertHeading = "Correct Flag Chosen"
                score += 1
                updateHighScore()
            } else {
                scoreAlertHeading = "Incorrect Flag Chosen"
                score = 0
            }
            showAlert = true
        }
        
        func animateFlag(_ number: Int) {
            withAnimation {
                rotationAmount[number] = 360
                opacity[(number + 1) % 3] = 0.25
                opacity[(number + 2) % 3] = 0.25
                
                scale[(number + 1) % 3] = 0.75
                scale[(number + 2) % 3] = 0.75
            }
        }
        
        func askQuestion() {
            withAnimation(.linear(duration: 0.2)) {
                opacity = [0, 0, 0]
            } completion: {
                countries.shuffle()
                correctAnswer = Int.random(in: 0...2)
                
                rotationAmount = [0.0, 0.0, 0.0]
                scale = [1.0, 1.0, 1.0]
                
                withAnimation(.linear(duration: 0.5)) {
                    opacity = [1, 1, 1]
                }
            }
        }
        
        func updateHighScore() {
            if (score > highscore) {
                highscore = score
            }
        }
        
        var body: some View {
            ZStack {
                LinearGradient(colors: [.blue, .black], startPoint: .top, endPoint: .bottom)
    //                        Color(red:1.0, green:0.6, blue:0.0)
                    .ignoresSafeArea()
                VStack {
                    VStack {
                        VStack {
                            Text("Guess The Flag")
                                .fontWeight(.semibold)
                            
                            Text(countries[correctAnswer])
                                .titleStyle()
                        }
                        
                        VStack(spacing: 30) {
                            ForEach (0..<3) { number in
                                Button {
                                    animateFlag(number)
                                    chooseFlag(number)
                                } label: {
                                    FlagImage(countries: countries, number: number)
                                }
                               .rotation3DEffect(.degrees(rotationAmount[number]), axis: (0, 1, 0))
                               .opacity(opacity[number])
                               .scaleEffect(scale[number])
                            }
                        }
                        
                        Text("\(score)")
                            .padding(.top, 30)
                            .font(.system(size: 60))

                        Text("Highscore: \(highscore)")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(.regularMaterial)
                    .clipShape(.rect(cornerRadius: 50))
                }
                .padding(.horizontal, 20)
            }
            
            .alert(scoreAlertHeading, isPresented: $showAlert) {
                Button() {
                    askQuestion()
                } label: {
                    Text("Continue")
                }
            } message: {
                Text("Score: \(score)\nHighscore: \(highscore)")
            }
        }
    }

    #Preview {
        ContentView()
    }
