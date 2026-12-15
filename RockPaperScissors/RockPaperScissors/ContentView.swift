import SwiftUI

struct ContentView: View {
    let moves: [String] = ["Rock", "Paper", "Scissors"]
    @State private var robotChoice: Int = Int.random(in: 0...2)
    @State private var shouldPlayerWin = Bool.random()
    
    @State private var score = 0
    @State private var highScore = 0
    @State private var roundNumber = 1
    @State private var finalScore = 0
    
    @State private var showAlert = false
    @State private var alertHeading = "Game Over"
    
    let movesAsEmoji = ["🪨", "📄", "✂️"]
    
    func chooseMove(_ number: Int) {
        if (shouldPlayerWin){
            if (number == (robotChoice + 1) % 3) {
                score += 1
            }
        } else {
            if (number == (robotChoice - 1 + 3) % 3) {
                score += 1
            }
        }
        
        askQuestion()
    }
    
    func askQuestion() {
        robotChoice = Int.random(in: 0...2)
        shouldPlayerWin = Bool.random()
        roundNumber += 1
        
        if (roundNumber > 10) {
            resetGame()
        }
    }
    
    func resetGame() {
        finalScore = score
        if (score > highScore) {
            highScore = score
        }
        
        showAlert = true
        roundNumber = 1
        score = 0
        robotChoice = Int.random(in: 0...2)
        shouldPlayerWin = Bool.random()
    }
    
    var body: some View {
        VStack{
            Text("Robot's move: \(movesAsEmoji[robotChoice])")
                .fontWeight(.semibold)
                .font(.title)
            
            if shouldPlayerWin {
                Text("Try to win")
                    .fontWeight(.semibold)
                    .font(.title)
            } else {
                Text("Try to lose")
                    .fontWeight(.semibold)
                    .font(.title)
            }
            
            HStack {
                ForEach(0..<3) { index in
                    Button {
                        chooseMove(index)
                    } label: {
                        Text(movesAsEmoji[index])
                            .padding()
                            .background(.thinMaterial, in: .rect(cornerRadius: 20))
                    }
                }
            }
            .font(.system(size: 70))
            
            Text("Score \(score)")
                .fontWeight(.semibold)
            
            Text("Round \(roundNumber) of 10")
            
            Button {
                resetGame()
            } label: {
                Text("reset game")
                    .padding(.horizontal)
            }
            .buttonStyle(.glassProminent)
            .tint(.red)
            
            
            Text("Highscore \(highScore) out of 10")
                .padding(.top)
        }
        
        .alert(alertHeading, isPresented: $showAlert) {
            Button {
                
            } label: {
                Text("Continue")
            }
        } message: {
            Text("You scored \(finalScore)\nYour highscore is \(highScore)")
        }
    }
}

#Preview {
    ContentView()
}
